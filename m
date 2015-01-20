From: "Dario Bertini" <dario.bertini@nccgroup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add redis-3.0.0-rc2
Date: Tue, 20 Jan 2015 13:44:36 +0000
Message-ID: <5867.patch.a010daa8e34f@nixpkgs.nixlore.dev>
In-Reply-To: <5867@nixpkgs.nixlore.dev>
References: <5867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5867/commits/a010daa8e34fc28e9c7c7b39b234ecc1b5073f62
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/redis/3.nix  | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/servers/nosql/redis/3.nix

diff --git a/pkgs/servers/nosql/redis/3.nix b/pkgs/servers/nosql/redis/3.nix
new file mode 100644
index 000000000000..ccd5ccdb37fe
--- /dev/null
+++ b/pkgs/servers/nosql/redis/3.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  version = "3.0.0-rc2";
+  name = "redis-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/antirez/redis/archive/${version}.tar.gz";
+    sha256 = "3713194850e1b75fa01f17249a69e67636c1ad3f148fd15950d08d7a87bcf463";
+  };
+
+  makeFlags = "PREFIX=$(out)";
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = http://redis.io;
+    description = "An open source, advanced key-value store";
+    license = stdenv.lib.licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.berdario ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9bcb526f3aeb..e0c792ddbe7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7984,6 +7984,7 @@ let
   radius = callPackage ../servers/radius { };
 
   redis = callPackage ../servers/nosql/redis { };
+  redis3 = callPackage ../servers/nosql/redis/3.nix { };
 
   redstore = callPackage ../servers/http/redstore { };
 
