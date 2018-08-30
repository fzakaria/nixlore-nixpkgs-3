From: "Renato Florentino Garcia" <fgarcia.renato@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ratelimiter: init at 1.2.0.post0
Date: Thu, 30 Aug 2018 23:30:07 +0000
Message-ID: <45828.patch.96dba9304c29@nixpkgs.nixlore.dev>
In-Reply-To: <45828@nixpkgs.nixlore.dev>
References: <45828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45828/commits/96dba9304c2963f12f56e7b15171b030dee9a75d
X-GitHub-Login: renatoGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../python-modules/ratelimiter/default.nix    | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/ratelimiter/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1800c6d8f49a..d0791741ada6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3381,6 +3381,11 @@
     github = "relrod";
     name = "Ricky Elrod";
   };
+  renatoGarcia = {
+    email = "fgarcia.renato@gmail.com";
+    github = "renatoGarcia";
+    name = "Renato Garcia";
+  };
   renzo = {
     email = "renzocarbonara@gmail.com";
     github = "k0001";
diff --git a/pkgs/development/python-modules/ratelimiter/default.nix b/pkgs/development/python-modules/ratelimiter/default.nix
new file mode 100644
index 000000000000..b799a8ac8c3f
--- /dev/null
+++ b/pkgs/development/python-modules/ratelimiter/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, buildPythonPackage, fetchPypi, pytest }:
+
+let
+  pname = "ratelimiter";
+  version = "1.2.0.post0";
+in buildPythonPackage {
+  inherit pname version;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "5c395dcabdbbde2e5178ef3f89b568a3066454a6ddc223b76473dac22f89b4f7";
+  };
+
+  preConfigure = ''
+    export LC_ALL="en_US.UTF-8"
+  '';
+
+  buildInputs = [ pytest ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/RazerM/ratelimiter;
+    description = "Simple Python module providing rate limiting";
+    license = licenses.asl20;
+    longDescription = ''
+    The RateLimiter module ensures that an operation will not be executed more than a
+    given number of times on a given period. This can prove useful when working with third
+    parties APIs which require for example a maximum of 10 requests per second.
+    '';
+    platforms = platforms.all;
+    maintainers = [ maintainers.renatoGarcia ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5647bc5fdd7a..32903106eea1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17377,6 +17377,8 @@ EOF
   libtorrentRasterbar = (toPythonModule (pkgs.libtorrentRasterbar.override {
     inherit python;
   })).python;
+
+  ratelimiter = callPackage ../development/python-modules/ratelimiter { };
 });
 
 in fix' (extends overrides packages)
