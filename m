From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rquickshare: fix build failure with newer rustc
Date: Sun, 27 Dec 2026 10:33:06 +0000
Message-ID: <607987.patch.1c626bc41b02@nixpkgs.nixlore.dev>
In-Reply-To: <607987@nixpkgs.nixlore.dev>
References: <607987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607987/commits/1c626bc41b02848de9a6adde7a18080319626517
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work around rust-lang/rust#148922 (never-type fallback) in the vendored
bluer-0.17.3 crate by explicitly annotating `()` on the affected
`call_method` / `method_call` calls in `postPatch`, matching the
existing `libappindicator-sys` substitution.

Fixes #607981
---
 pkgs/by-name/rq/rquickshare/package.nix | 31 +++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
index ecd596f9bb66..640700bed97b 100644
--- a/pkgs/by-name/rq/rquickshare/package.nix
+++ b/pkgs/by-name/rq/rquickshare/package.nix
@@ -42,6 +42,37 @@ rustPlatform.buildRustPackage rec {
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
       --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+
+    # Workaround for rust-lang/rust#148922 (never-type fallback in bluer 0.17.3)
+    # Remove once upstream updates bluer: https://github.com/Martichou/rquickshare/issues/459
+    substituteInPlace $cargoDepsCopy/*/bluer-0.17.3/src/adapter.rs \
+      --replace-fail 'self.call_method("SetDiscoveryFilter"' 'self.call_method::<_, ()>("SetDiscoveryFilter"' \
+      --replace-fail 'self.call_method("StartDiscovery"' 'self.call_method::<_, ()>("StartDiscovery"' \
+      --replace-fail 'self.call_method("RemoveDevice"' 'self.call_method::<_, ()>("RemoveDevice"'
+    substituteInPlace $cargoDepsCopy/*/bluer-0.17.3/src/adv.rs \
+      --replace-fail 'proxy.method_call(MANAGER_INTERFACE, "RegisterAdvertisement"' 'proxy.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RegisterAdvertisement"'
+    substituteInPlace $cargoDepsCopy/*/bluer-0.17.3/src/agent.rs \
+      --replace-fail 'proxy.method_call(MANAGER_INTERFACE, "RegisterAgent"' 'proxy.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RegisterAgent"' \
+      --replace-fail 'proxy.method_call(MANAGER_INTERFACE, "RequestDefaultAgent"' 'proxy.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RequestDefaultAgent"'
+    substituteInPlace $cargoDepsCopy/*/bluer-0.17.3/src/gatt/local.rs \
+      --replace-fail 'proxy.method_call(MANAGER_INTERFACE, "RegisterApplication"' 'proxy.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RegisterApplication"' \
+      --replace-fail '.method_call(MANAGER_INTERFACE, "RegisterApplication"' '.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RegisterApplication"'
+    substituteInPlace $cargoDepsCopy/*/bluer-0.17.3/src/gatt/remote.rs \
+      --replace-fail 'self.call_method("WriteValue"' 'self.call_method::<_, ()>("WriteValue"' \
+      --replace-fail 'self.call_method("StartNotify"' 'self.call_method::<_, ()>("StartNotify"'
+    substituteInPlace $cargoDepsCopy/*/bluer-0.17.3/src/mesh/management.rs \
+      --replace-fail 'self.call_method("AddNode"' 'self.call_method::<_, ()>("AddNode"'
+    substituteInPlace $cargoDepsCopy/*/bluer-0.17.3/src/mesh/network.rs \
+      --replace-fail 'self.call_method("Join"' 'self.call_method::<_, ()>("Join"'
+    substituteInPlace $cargoDepsCopy/*/bluer-0.17.3/src/mesh/node.rs \
+      --replace-fail 'self.call_method("Publish"' 'self.call_method::<_, ()>("Publish"' \
+      --replace-fail 'self.call_method("Send"' 'self.call_method::<_, ()>("Send"' \
+      --replace-fail 'self.call_method("DevKeySend"' 'self.call_method::<_, ()>("DevKeySend"' \
+      --replace-fail 'self.call_method("AddAppKey"' 'self.call_method::<_, ()>("AddAppKey"'
+    substituteInPlace $cargoDepsCopy/*/bluer-0.17.3/src/monitor.rs \
+      --replace-fail 'proxy.method_call(MANAGER_INTERFACE, "RegisterMonitor"' 'proxy.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RegisterMonitor"'
+    substituteInPlace $cargoDepsCopy/*/bluer-0.17.3/src/rfcomm/profile.rs \
+      --replace-fail '.method_call(' '.method_call::<(), _, _, _>('
   '';
 
   pnpmRoot = "app/main";
