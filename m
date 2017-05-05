From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] ocamlPackages.sexplib: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:26 +0000
Message-ID: <25534.patch.231a2baac711@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/231a2baac7117d600b5584a9be4988d0a9986786
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more recent 0.9.1 version exists, but the last version of bin_prot (0.9.0)
won't build with it.
---
 .../ocaml-modules/janestreet/sexplib-0.9.nix           | 10 ++++++++++
 pkgs/top-level/ocaml-packages.nix                      |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/sexplib-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/sexplib-0.9.nix b/pkgs/development/ocaml-modules/janestreet/sexplib-0.9.nix
new file mode 100644
index 000000000000..5b913c69e3b0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/sexplib-0.9.nix
@@ -0,0 +1,10 @@
+{newBuildOcamlJane, base}:
+
+newBuildOcamlJane {
+  name = "sexplib";
+  hash = "1cj0sv7zwy6njckiszym57zjwdkay78r9fncblsacqijzsdjl6dd";
+
+  propagatedBuildInputs = [ base ];
+
+  meta.description = "Automated S-expression conversion";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d9fbd52f4ff5..b2451ef31dc8 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -712,6 +712,8 @@ let
       then callPackage ../development/ocaml-modules/janestreet/sexplib.nix {}
       else sexplib_p4;
 
+    sexplib_0_9 = callPackage ../development/ocaml-modules/janestreet/sexplib-0.9.nix {};
+
     variantslib =
       if lib.versionOlder "4.02" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/variantslib.nix {}
