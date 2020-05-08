From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos-container: Add tests to passthru for CI
Date: Fri, 08 May 2020 14:38:04 +0000
Message-ID: <87268.patch.dc26602aedb9@nixpkgs.nixlore.dev>
In-Reply-To: <87268@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268/commits/dc26602aedb9831093ff5c25673354751532a4d1
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/virtualization/nixos-container/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/virtualization/nixos-container/default.nix b/pkgs/tools/virtualization/nixos-container/default.nix
index 4d46ec3299b4..be17753b3436 100644
--- a/pkgs/tools/virtualization/nixos-container/default.nix
+++ b/pkgs/tools/virtualization/nixos-container/default.nix
@@ -4,6 +4,7 @@
 , util-linux
 , configurationDirectory ? "/etc/nixos-containers"
 , stateDirectory ? "/var/lib/nixos-containers"
+, nixosTests
 }:
 
 substituteAll {
@@ -17,6 +18,17 @@ substituteAll {
 
     inherit configurationDirectory stateDirectory;
 
+    passthru = {
+      tests = {
+        inherit (nixosTests)
+          containers-imperative
+          containers-ip
+          containers-tmpfs
+          containers-ephemeral
+          ;
+      };
+    };
+
     postInstall = ''
       t=$out/share/bash-completion/completions
       mkdir -p $t
