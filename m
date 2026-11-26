From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/systemd/coredump: use runCommand instead of substitute
Date: Thu, 26 Nov 2026 20:21:33 +0000
Message-ID: <593818.patch.06286ee69460@nixpkgs.nixlore.dev>
In-Reply-To: <593818@nixpkgs.nixlore.dev>
References: <593818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593818/commits/06286ee694602248639009fd84380be6bd9f4eed
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126202133.kNnqJvFR7x6XhlltURRs_RaULkAWOIub9fGiXUaY1yY@z>

---
 .../modules/system/boot/systemd/coredump.nix  | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
index 99b37c0ae497..3e23b65870e4 100644
--- a/nixos/modules/system/boot/systemd/coredump.nix
+++ b/nixos/modules/system/boot/systemd/coredump.nix
@@ -67,17 +67,20 @@ in
           # the path to `systemd` with a symlink that has a constant-length path.
           #
           # See: https://github.com/NixOS/nixpkgs/issues/213408
-          pkgs.substitute {
-            src = "${systemd}/example/sysctl.d/50-coredump.conf";
-            substitutions = [
-              "--replace-fail"
-              "${systemd}"
-              "${pkgs.symlinkJoin {
-                name = "systemd";
-                paths = [ systemd ];
-              }}"
-            ];
-          };
+          pkgs.runCommand "50-coredump.conf"
+            {
+              strictDeps = true;
+              __structuredAttrs = true;
+            }
+            ''
+              substitute "${systemd}/example/sysctl.d/50-coredump.conf" $out \
+                --replace-fail "${systemd}" "${
+                  pkgs.symlinkJoin {
+                    name = "systemd";
+                    paths = [ systemd ];
+                  }
+                }"
+            '';
       };
 
       users.users.systemd-coredump = {
