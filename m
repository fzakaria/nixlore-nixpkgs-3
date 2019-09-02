From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libco: init at unstable-20190821
Date: Mon, 02 Sep 2019 16:26:32 +0000
Message-ID: <67955.patch.244dee3b4490@nixpkgs.nixlore.dev>
In-Reply-To: <67955@nixpkgs.nixlore.dev>
References: <67955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67955/commits/244dee3b44900f1b8a67f7f548ded5de9385ee36
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libco/default.nix | 30 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/libco/default.nix

diff --git a/pkgs/development/libraries/libco/default.nix b/pkgs/development/libraries/libco/default.nix
new file mode 100644
index 000000000000..97b963e8b8d6
--- /dev/null
+++ b/pkgs/development/libraries/libco/default.nix
@@ -0,0 +1,30 @@
+{ stdenv
+, fetchFromGitHub
+}:
+
+let
+  pname = "libco";
+  version = "unstable-20190821";
+
+in stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "canonical";
+    repo = pname;
+    rev = "b8b70b0cf5d6c6521174001133bb4fde6cce761a";
+    sha256 = "0wf6lhk72iq37h32s8sf373z45cls86rk66dsnq0d130s3clx93q";
+  };
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "libco is a cooperative multithreading library written in C89";
+    homepage = "https://github.com/CanonicalLtd/libco";
+    license = licenses.isc;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d27cccbc9c9a..0a4968bca739 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13700,6 +13700,8 @@ in
       echo -n "8250984a368079bb1838d48d99f8c1a6282e00bc" > manifest.uuid
     '';
   });
+  libco = callPackage ../development/libraries/libco { };
+
 
   dqlite = callPackage ../development/libraries/dqlite { };
 
