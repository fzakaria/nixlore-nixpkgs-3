From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] ocamlPackages.dns-client: init at 4.4.1
Date: Wed, 08 Apr 2020 06:48:31 +0000
Message-ID: <84691.patch.69bdc3a59d82@nixpkgs.nixlore.dev>
In-Reply-To: <84691@nixpkgs.nixlore.dev>
References: <84691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84691/commits/69bdc3a59d828cfe26bfca2cf24645e39139bccd
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dns/client.nix | 12 ++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/dns/client.nix

diff --git a/pkgs/development/ocaml-modules/dns/client.nix b/pkgs/development/ocaml-modules/dns/client.nix
new file mode 100644
index 000000000000..d007533fe45b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dns/client.nix
@@ -0,0 +1,12 @@
+{ lib, buildDunePackage, dns, ocaml_lwt, mirage-clock, mirage-random, mirage-stack, mtime, randomconv }:
+
+buildDunePackage {
+  pname = "dns-client";
+  inherit (dns) src version;
+
+  propagatedBuildInputs = [ dns mtime ocaml_lwt mirage-clock mirage-random mirage-stack randomconv ];
+
+  meta = dns.meta // {
+    description = "Pure DNS resolver API";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 4296d0d6ccaf..d3f02912f531 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -216,6 +216,8 @@ let
 
     dns =  callPackage ../development/ocaml-modules/dns { };
 
+    dns-client =  callPackage ../development/ocaml-modules/dns/client.nix { };
+
     dolmen =  callPackage ../development/ocaml-modules/dolmen { };
 
     dolog = callPackage ../development/ocaml-modules/dolog { };
