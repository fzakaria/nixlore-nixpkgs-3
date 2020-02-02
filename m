From: "Bernardo Meurer" <meurerbernardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] date: init at 2.4.1
Date: Sun, 02 Feb 2020 21:36:42 +0000
Message-ID: <79126.patch.31c9f4428ff4@nixpkgs.nixlore.dev>
In-Reply-To: <79126@nixpkgs.nixlore.dev>
References: <79126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79126/commits/31c9f4428ff4561265b57b44518cf2ec0ca07585
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/date/default.nix | 32 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/date/default.nix

diff --git a/pkgs/development/libraries/date/default.nix b/pkgs/development/libraries/date/default.nix
new file mode 100644
index 000000000000..3d8e8dc8e489
--- /dev/null
+++ b/pkgs/development/libraries/date/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, curl
+}: stdenv.mkDerivation rec {
+  pname = "date";
+  version = "2.4.1";
+
+  src = fetchFromGitHub {
+    owner = "HowardHinnant";
+    repo = "date";
+    rev = "v${version}";
+    sha256 = "1761y28zc6a5adnp09pkjjgir2i0b065gdy0jwwqwi0q3g1zp0h5";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ curl ];
+
+  cmakeFlags = [
+    "-DBUILD_TZ_LIB=true"
+    "-DBUILD_SHARED_LIBS=true"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A date and time library based on the C++11/14/17 <chrono> header";
+    homepage = "https://github.com/HowardHinnant/date";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lovesegfault ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5790a0330588..4516d83695ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1549,6 +1549,8 @@ in
 
   datasette = with python3Packages; toPythonApplication datasette;
 
+  date = callPackage ../development/libraries/date { };
+
   datefudge = callPackage ../tools/system/datefudge { };
 
   dateutils = callPackage ../tools/misc/dateutils { };
