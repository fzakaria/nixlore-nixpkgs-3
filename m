From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] ocamlPackages.irmin-graphql: init at 2.0.0
Date: Mon, 09 Dec 2019 17:07:49 +0000
Message-ID: <75376.patch.186e55f7461e@nixpkgs.nixlore.dev>
In-Reply-To: <75376@nixpkgs.nixlore.dev>
References: <75376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75376/commits/186e55f7461e50205a7744b853446c8334dd516d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/irmin/graphql.nix           | 20 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/irmin/graphql.nix

diff --git a/pkgs/development/ocaml-modules/irmin/graphql.nix b/pkgs/development/ocaml-modules/irmin/graphql.nix
new file mode 100644
index 000000000000..abcdc3d58dd2
--- /dev/null
+++ b/pkgs/development/ocaml-modules/irmin/graphql.nix
@@ -0,0 +1,20 @@
+{ lib, buildDunePackage, cohttp-lwt, graphql-cohttp, graphql-lwt, irmin }:
+
+buildDunePackage rec {
+
+  pname = "irmin-graphql";
+
+  inherit (irmin) version src;
+
+  propagatedBuildInputs = [ cohttp-lwt graphql-cohttp graphql-lwt irmin ];
+
+  doCheck = true;
+
+  meta = irmin.meta // {
+    description = "GraphQL server for Irmin";
+  };
+
+}
+
+
+
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 12243e92ec09..e1601cd1e905 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -376,6 +376,8 @@ let
 
     irmin-git = callPackage ../development/ocaml-modules/irmin/git.nix { };
 
+    irmin-graphql = callPackage ../development/ocaml-modules/irmin/graphql.nix { };
+
     irmin-http = callPackage ../development/ocaml-modules/irmin/http.nix { };
 
     irmin-mem = callPackage ../development/ocaml-modules/irmin/mem.nix { };
