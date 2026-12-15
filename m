From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extra-container 1.0.1->1.1.0
Date: Tue, 15 Dec 2026 03:03:44 +0000
Message-ID: <602616.patch.db94cd21637e@nixpkgs.nixlore.dev>
In-Reply-To: <602616@nixpkgs.nixlore.dev>
References: <602616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602616/commits/db94cd21637e80f2e128db71133d9bf53b894525
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md |  2 ++
 pkgs/by-name/ex/extra-container/package.nix       | 15 +++++++++++----
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 007b6522bfe4..e5c767858f69 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -27,6 +27,8 @@
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
   For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
 
+- `extra-container` fixes a security issue: a local user could get their public key authorized for root SSH login to a container.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
diff --git a/pkgs/by-name/ex/extra-container/package.nix b/pkgs/by-name/ex/extra-container/package.nix
index b23246d8d7f4..1573a1a3a7b4 100644
--- a/pkgs/by-name/ex/extra-container/package.nix
+++ b/pkgs/by-name/ex/extra-container/package.nix
@@ -3,19 +3,20 @@
   lib,
   nixos-container,
   openssh,
+  e2fsprogs,
   glibcLocales,
   fetchFromGitHub,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "extra-container";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "extra-container";
     repo = "extra-container";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uzuNW98yVwhG7fFpM0n9kRj38MGb4lgxz70QBcpdQh0=";
+    hash = "sha256-8xehC5x3gbni+JaYGgA6s57ZekZBmM4JQjGikj8cwKo=";
   };
 
   buildCommand = ''
@@ -24,8 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
     share=$out/share/extra-container
     install $src/eval-config.nix -Dt $share
 
-    # Use existing PATH for systemctl and machinectl
-    scriptPath="export PATH=${lib.makeBinPath [ openssh ]}:\$PATH"
+    # Use existing PATH for systemctl and machinectl.
+    # e2fsprogs provides chattr, required by `nixos-container destroy`
+    scriptPath="export PATH=${
+      lib.makeBinPath [
+        openssh
+        e2fsprogs
+      ]
+    }:\$PATH"
 
     sed -i "
       s|evalConfig=.*|evalConfig=$share/eval-config.nix|
