From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] async_ssl: init at 113.33.03
Date: Sat, 18 Feb 2017 22:01:39 +0000
Message-ID: <22967.patch.1603033fbcc6@nixpkgs.nixlore.dev>
In-Reply-To: <22967@nixpkgs.nixlore.dev>
References: <22967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22967/commits/1603033fbcc67efd88b90c3c6b2ec4dd16109c28
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/async_ssl.nix       | 16 ++++++++++++++++
 pkgs/top-level/ocaml-packages.nix                | 10 +++++++++-
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/async_ssl.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/async_ssl.nix b/pkgs/development/ocaml-modules/janestreet/async_ssl.nix
new file mode 100644
index 000000000000..fc549ce13223
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/async_ssl.nix
@@ -0,0 +1,16 @@
+{stdenv, buildOcamlJane, fetchurl, async, ctypes, openssl }:
+
+buildOcamlJane rec {
+  name = "async_ssl";
+  version = "113.33.03";
+  hash = "1f0sprdkhr1wlf4lg3yrbhgpbpx3hw696xnki6v8przhs2z10xsq";
+  buildInputs = [ openssl ];
+  propagatedBuildInputs = [ async ctypes ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/janestreet/async_ssl;
+    description = "Async wrappers for ssl";
+    license = licenses.asl20;
+    maintainers = [ maintainers.sternenseemann ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 615268e3778e..33019c873a61 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -36,7 +36,15 @@ let
 
     async_shell = callPackage ../development/ocaml-modules/async_shell { };
 
-    async_ssl = callPackage ../development/ocaml-modules/async_ssl { };
+    async_ssl_p4 =
+      if lib.versionOlder "4.02" ocaml.version
+      then callPackage ../development/ocaml-modules/async_ssl { }
+      else null;
+
+    async_ssl =
+      if lib.versionOlder "4.02" ocaml.version
+      then callPackage ../development/ocaml-modules/janestreet/async_ssl.nix {}
+      else async_ssl_p4;
 
     async_unix_p4 = callPackage ../development/ocaml-modules/async_unix { };
 
