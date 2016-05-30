From: "Florent Becker" <Florent.Becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] eliom 5.0 is only available with a ppx-enabled ocaml
Date: Mon, 30 May 2016 16:09:49 +0000
Message-ID: <15833.patch.33a5a132e574@nixpkgs.nixlore.dev>
In-Reply-To: <15833@nixpkgs.nixlore.dev>
References: <15833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15833/commits/33a5a132e574bf2ef41a7285edb03f2a71098a19
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea416f730e33..86c5329a14a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4908,7 +4908,10 @@ in
 
     eff = callPackage ../development/interpreters/eff { };
 
-    eliom = callPackage ../development/ocaml-modules/eliom { };
+    eliom =
+       if lib.versionAtLeast ocaml_version "4.02"
+       then callPackage ../development/ocaml-modules/eliom { }
+       else null;
 
     enumerate = callPackage ../development/ocaml-modules/enumerate { };
 
