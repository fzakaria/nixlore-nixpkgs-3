From: "Florent Becker" <Florent.Becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] prooftree: force ocaml 4.01
Date: Thu, 16 Feb 2017 16:01:40 +0000
Message-ID: <22871.patch.b0d7d60fd4af@nixpkgs.nixlore.dev>
In-Reply-To: <22871@nixpkgs.nixlore.dev>
References: <22871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22871/commits/b0d7d60fd4afb938fa92294c012f8ae2e5c80294
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ocaml-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 750fb7324a4b..aab1f31d68cf 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -723,7 +723,10 @@ let
       camlp5 = camlp5_transitional;
     };
 
-    prooftree = callPackage ../applications/science/logic/prooftree {
+    prooftree =
+      if lib.versionOlder "4.01" ocaml.version
+      then null
+      else callPackage ../applications/science/logic/prooftree {
       camlp5 = camlp5_transitional;
     };
   };
