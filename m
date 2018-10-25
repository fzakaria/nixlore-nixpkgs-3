From: "Arian van Putten" <aeroboy94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vault: Use new yarn2nix
Date: Thu, 25 Oct 2018 00:38:25 +0000
Message-ID: <49082.patch.03fdfe6f65a8@nixpkgs.nixlore.dev>
In-Reply-To: <49082@nixpkgs.nixlore.dev>
References: <49082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49082/commits/03fdfe6f65a8c936f419ae08a51c96d514f02d62
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vault/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
index 4bf35ff6086a..bc5027a1982f 100644
--- a/pkgs/tools/security/vault/default.nix
+++ b/pkgs/tools/security/vault/default.nix
@@ -22,6 +22,8 @@ in stdenv.mkDerivation rec {
 
 
   ui = yarn2nix.mkYarnPackage {
+    pname = "vault";
+    inherit version;
     src = "${src}/ui";
     yarnNix = ./yarn.nix;
     extraBuildInputs = [ nodePackages.node-gyp-build ];
