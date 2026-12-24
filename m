From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-server: remove upstreamed patch fix-seat-unwrap-panic.patch
Date: Thu, 24 Dec 2026 03:14:53 +0000
Message-ID: <606761.patch.a6d8a3310c2c@nixpkgs.nixlore.dev>
In-Reply-To: <606761@nixpkgs.nixlore.dev>
References: <606761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606761/commits/a6d8a3310c2c0f4c78cc11f36278b76b1ce8ebc5
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Before PR:

```text
https://cache.nixos.org/nqi5v71zz6ifcwpy0gm52g7s0wkwjb47.narinfo
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/pi29mprpca82x4lyh32vkvkvipss4vc7-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/7kr3ghs64jkpns9bcxw9frdzwsadwqj4-fix-seat-unwrap-panic.patch
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/wayland/xdg/backend.rs b/src/wayland/xdg/backend.rs
|index e3860b8..9404a86 100644
|--- a/src/wayland/xdg/backend.rs
|+++ b/src/wayland/xdg/backend.rs
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
can't find file to patch at input line 21
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/wayland/xdg/surface.rs b/src/wayland/xdg/surface.rs
|index ddc3562..df733da 100644
|--- a/src/wayland/xdg/surface.rs
|+++ b/src/wayland/xdg/surface.rs
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
can't find file to patch at input line 43
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/wayland/xdg/toplevel.rs b/src/wayland/xdg/toplevel.rs
|index b10223e..a2e0f93 100644
|--- a/src/wayland/xdg/toplevel.rs
|+++ b/src/wayland/xdg/toplevel.rs
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
```

- After PR:

```text
./result
└── bin
    └── stardust-xr-server
```
---
 .../fix-seat-unwrap-panic.patch               | 58 -------------------
 .../by-name/st/stardust-xr-server/package.nix |  9 ---
 2 files changed, 67 deletions(-)
 delete mode 100644 pkgs/by-name/st/stardust-xr-server/fix-seat-unwrap-panic.patch

diff --git a/pkgs/by-name/st/stardust-xr-server/fix-seat-unwrap-panic.patch b/pkgs/by-name/st/stardust-xr-server/fix-seat-unwrap-panic.patch
deleted file mode 100644
index 6655e059115e..000000000000
--- a/pkgs/by-name/st/stardust-xr-server/fix-seat-unwrap-panic.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-diff --git a/src/wayland/xdg/backend.rs b/src/wayland/xdg/backend.rs
-index e3860b8..9404a86 100644
---- a/src/wayland/xdg/backend.rs
-+++ b/src/wayland/xdg/backend.rs
-@@ -29,9 +29,9 @@ pub struct XdgBackend {
- }
- 
- impl XdgBackend {
--	pub fn new(seat: &Arc<Seat>, toplevel: &Arc<Toplevel>) -> Self {
-+	pub fn new(seat: Weak<Seat>, toplevel: &Arc<Toplevel>) -> Self {
- 		Self {
--			seat: Arc::downgrade(seat),
-+			seat,
- 			toplevel: Arc::downgrade(toplevel),
- 			children: DashMap::new(),
- 		}
-diff --git a/src/wayland/xdg/surface.rs b/src/wayland/xdg/surface.rs
-index ddc3562..df733da 100644
---- a/src/wayland/xdg/surface.rs
-+++ b/src/wayland/xdg/surface.rs
-@@ -74,7 +74,6 @@ impl XdgSurface for Surface {
- 
- 		let toplevel_weak = Arc::downgrade(&toplevel);
- 		let display = client.get::<Display>(ObjectId::DISPLAY).unwrap();
--		let seat = Arc::downgrade(display.seat.get().unwrap());
- 		let pid = display.pid;
- 		let configured = self.configured.clone();
- 		let mut first_commit = true;
-@@ -94,7 +93,8 @@ impl XdgSurface for Surface {
- 				&& configured.load(std::sync::atomic::Ordering::SeqCst)
- 				&& surface.currently_has_valid_buffer()
- 			{
--				let mapped_inner = MappedInner::create(&seat.upgrade().unwrap(), &toplevel, pid);
-+				let seat = display.seat.get().map(Arc::downgrade).unwrap_or_default();
-+				let mapped_inner = MappedInner::create(seat, &toplevel, pid);
- 				*surface.panel_item.lock() = Arc::downgrade(&mapped_inner.panel_item);
- 				mapped_lock.replace(mapped_inner);
- 				return false;
-diff --git a/src/wayland/xdg/toplevel.rs b/src/wayland/xdg/toplevel.rs
-index b10223e..a2e0f93 100644
---- a/src/wayland/xdg/toplevel.rs
-+++ b/src/wayland/xdg/toplevel.rs
-@@ -13,6 +13,7 @@ use crate::{
- use mint::Vector2;
- use parking_lot::Mutex;
- use std::sync::Arc;
-+use std::sync::Weak;
- use waynest::ObjectId;
- pub use waynest_protocols::server::stable::xdg_shell::xdg_toplevel::*;
- use waynest_server::Client as _;
-@@ -23,7 +24,7 @@ pub struct MappedInner {
- 	pub panel_item: Arc<PanelItem<XdgBackend>>,
- }
- impl MappedInner {
--	pub fn create(seat: &Arc<Seat>, toplevel: &Arc<Toplevel>, pid: Option<i32>) -> Self {
-+	pub fn create(seat: Weak<Seat>, toplevel: &Arc<Toplevel>, pid: Option<i32>) -> Self {
- 		let (panel_item_node, panel_item) =
- 			PanelItem::create(Box::new(XdgBackend::new(seat, toplevel)), pid);
diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
index 58a4638aa829..8e0a2b19d864 100644
--- a/pkgs/by-name/st/stardust-xr-server/package.nix
+++ b/pkgs/by-name/st/stardust-xr-server/package.nix
@@ -27,15 +27,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-tQOjYiUDXvZdDV+7DcdLLGMIDTVy975Bo9Zf5aPyYKc=";
   };
 
-  patches = [
-    # nixosTests/flatland hits a bug:
-    # it is permissible for a client to create an xdg_toplevel
-    # before binding wl_seat; weston-presentation-shm never
-    # binds a wl_seat since it doesn't need to accept input
-    # TODO(@Pandapip1): upstream
-    ./fix-seat-unwrap-panic.patch
-  ];
-
   cargoHash = "sha256-Y8OnHdyXGup1/AzPhdm97bt1gsgl2d7N2dIR2FN/+EA=";
 
   __structuredAttrs = true;
