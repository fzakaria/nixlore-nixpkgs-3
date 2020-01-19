From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zchunk: init at 1.1.5
Date: Sun, 19 Jan 2020 19:02:56 +0000
Message-ID: <78041.patch.e70c8684105f@nixpkgs.nixlore.dev>
In-Reply-To: <78041@nixpkgs.nixlore.dev>
References: <78041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78041/commits/e70c8684105f29432420ca027e447f9d05a6e6dc
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* argp-standalone for musl
* patches from void for musl (minors)
---
 pkgs/tools/compression/zchunk/default.nix | 42 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/compression/zchunk/default.nix

diff --git a/pkgs/tools/compression/zchunk/default.nix b/pkgs/tools/compression/zchunk/default.nix
new file mode 100644
index 000000000000..f0ab889cd29b
--- /dev/null
+++ b/pkgs/tools/compression/zchunk/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchFromGitHub, fetchpatch, meson, ninja, pkgconfig, curl, openssl, zstd, argp-standalone }:
+
+stdenv.mkDerivation rec {
+  pname = "zchunk";
+  version = "1.1.5";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "13sqjslk634mkklnmzdlzk9l9rc6g6migig5rln3irdnjrxvjf69";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/void-linux/void-packages/5aa57003367c31a6ced50a0fa144a2a3bd71b045/srcpkgs/zchunk/patches/001-musl.patch";
+      sha256 = "0dzchagcw67c02ns796savyadbhmc484wfr6kayql1w7b0i25mdz";
+      extraPrefix = "";
+    })
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/void-linux/void-packages/5aa57003367c31a6ced50a0fa144a2a3bd71b045/srcpkgs/zchunk/patches/002-musl.patch";
+      sha256 = "0f62q0cc144k9jd9lnf0b185szcl153gh9qg6jfximb46x99hvf4";
+      extraPrefix = "";
+    })
+  ];
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [ meson ninja pkgconfig ];
+  buildInputs =  [ curl openssl zstd ]
+    ++ stdenv.lib.optional stdenv.hostPlatform.isMusl argp-standalone;
+  NIX_LDFLAGS = stdenv.lib.optionalString stdenv.hostPlatform.isMusl "-largp";
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "Easy-to-delta, compressed file format";
+    license = licenses.bsd2;
+    homepage = "https://github.com/zchunk/zchunk";
+    maintainers = with maintainers; [ dtzWill ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec21cb75b45d..16142129cf95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7534,6 +7534,8 @@ in
 
   zbar = libsForQt5.callPackage ../tools/graphics/zbar { };
 
+  zchunk = callPackage ../tools/compression/zchunk { };
+
   zdelta = callPackage ../tools/compression/zdelta { };
 
   zerotierone = callPackage ../tools/networking/zerotierone { };
