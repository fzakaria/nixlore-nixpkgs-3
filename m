From: "Pavel Chuprikov" <pschuprikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] haskellPackages.hoggl: fix for newer servant API
Date: Fri, 20 Mar 2020 08:27:48 +0000
Message-ID: <82984.patch.5c4baaf942eb@nixpkgs.nixlore.dev>
In-Reply-To: <82984@nixpkgs.nixlore.dev>
References: <82984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82984/commits/5c4baaf942eba9cf4ac8fb1af8c0f06b33ff0c02
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 13566f3afd43..18d803563c51 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1485,4 +1485,13 @@ self: super: {
     sha256 = "097wqn8hxsr50b9mhndg5pjim5jma2ym4ylpibakmmb5m98n17zp";
   });
 
+  # hackage version does not support newer servant api
+  hoggl = overrideSrc super.hoggl {
+    src = pkgs.fetchFromGitHub {
+      owner = "markus1189";
+      repo = "hoggl";
+      rev = "3078887d4de16b54f798cd6f97a4e4906ed4f318";
+      sha256 = "14k25fbwbbbfgyjgxn6vjgfki0sm1al52b4lahcvv4fzq8gsa607";
+    };
+  };
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
