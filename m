From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] date: init at v2.4.1
Date: Sat, 25 Jan 2020 09:28:16 +0000
Message-ID: <78458.patch.1aec384e7e8c@nixpkgs.nixlore.dev>
In-Reply-To: <78458@nixpkgs.nixlore.dev>
References: <78458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78458/commits/1aec384e7e8c93e06df4973c10dd35046735f89e
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/date/default.nix | 38 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/libraries/date/default.nix

diff --git a/pkgs/development/libraries/date/default.nix b/pkgs/development/libraries/date/default.nix
new file mode 100644
index 000000000000..e4bef0fc3ddc
--- /dev/null
+++ b/pkgs/development/libraries/date/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, fetchpatch
+, cmake, ninja, curl }:
+
+stdenv.mkDerivation rec {
+  pname = "date";
+  version = "unstable-2019-01-16";
+
+  src = fetchFromGitHub {
+    owner = "HowardHinnant";
+    repo = "date";
+    rev = "9a0ee2542848ab8625984fc8cdbfb9b5414c0082";
+    sha256 = "0yxsn0hj22n61bjywysxqgfv7hj5xvsl6isma95fl8xrimpny083";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/HowardHinnant/date/pull/538.patch";
+      sha256 = "0k06a73jsdhpl293q2s51hr0ziyczfz3j7b13w36x2wppm6n71z5";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ninja ];
+
+  buildInputs = [ curl ];
+
+  cmakeFlags = [
+    "-DBUILD_TZ_LIB=true"
+    "-DBUILD_SHARED_LIBS=true"
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/HowardHinnant/date";
+    description = "A date and time library based on the C++11/14/17 <chrono> header";
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a07b8bd8ee7..f995b8dc8975 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11190,6 +11190,8 @@ in
     kerberos = if stdenv.isFreeBSD then libheimdal else kerberos;
   };
 
+  date = callPackage ../development/libraries/date {  };
+
   # Make bdb5 the default as it is the last release under the custom
   # bsd-like license
   db = db5;
