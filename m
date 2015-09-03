From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openlibm: init at 0.4.1
Date: Thu, 03 Sep 2015 23:07:27 +0000
Message-ID: <9649.patch.85bd9c327f54@nixpkgs.nixlore.dev>
In-Reply-To: <9649@nixpkgs.nixlore.dev>
References: <9649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9649/commits/85bd9c327f5479c8587f84b38306eeeee43b46d5
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/openlibm/default.nix         | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/openlibm/default.nix

diff --git a/pkgs/development/libraries/science/math/openlibm/default.nix b/pkgs/development/libraries/science/math/openlibm/default.nix
new file mode 100644
index 000000000000..4b5af7fedbd6
--- /dev/null
+++ b/pkgs/development/libraries/science/math/openlibm/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "openlibm-${version}";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "JuliaLang";
+    repo = "openlibm";
+    rev = "v${version}";
+    sha256 = "1s6mb00khjwqxzpxycr82nvfaicp9zcdjq6srx1dz1zdn4a349sh";
+  };
+
+  makeFlags = [ "prefix=" "DESTDIR=$(out)" ];
+
+  meta = with stdenv.lib; {
+    description = "An effort to have a high quality, portable, standalone C mathematical library";
+    homepage = "http://openlibm.org/";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ abbradar ];
+    license = with licenses; [ mit bsd2 isc ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fea38eb7de91..9b525702e491 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14416,6 +14416,8 @@ let
   # standard BLAS and LAPACK.
   openblasCompat = openblas.override { blas64 = false; };
 
+  openlibm = callPackage ../development/libraries/science/math/openlibm { };
+
   mathematica = callPackage ../applications/science/math/mathematica { };
   mathematica9 = callPackage ../applications/science/math/mathematica/9.nix { };
 
