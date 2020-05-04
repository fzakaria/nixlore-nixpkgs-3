From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxcrypt: init at 4.4.16
Date: Mon, 04 May 2020 22:30:24 +0000
Message-ID: <86851.patch.9195b94d628f@nixpkgs.nixlore.dev>
In-Reply-To: <86851@nixpkgs.nixlore.dev>
References: <86851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86851/commits/9195b94d628fad84bcc33e32b9058aa661cd50c2
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libxcrypt/default.nix           | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/libxcrypt/default.nix

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
new file mode 100644
index 000000000000..a75aca709ca7
--- /dev/null
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, autoconf, automake, libtool, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "libxcrypt";
+  version = "4.4.16";
+
+  src = fetchFromGitHub {
+    owner = "besser82";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256:1yyn33h9f0w4aahknvpqmzxjxzfhqy6g1d8x6x9wlwbpazx98xx7";
+  };
+
+  preConfigure = ''
+    patchShebangs autogen.sh
+    ./autogen.sh
+  '';
+
+  configureFlags = stdenv.lib.optional stdenv.hostPlatform.isx86 "--enable-fat=yes";
+
+  nativeBuildInputs = [ autoconf automake libtool pkg-config ];
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "Modern library for one-way hashing of passwords";
+    homepage = "https://github.com/besser82/libxcrypt";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ leenaars ];
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb7de0545f31..fc8b9f87ee82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13425,6 +13425,8 @@ in
 
   libx86 = callPackage ../development/libraries/libx86 {};
 
+  libxcrypt = callPackage ../development/libraries/libxcrypt { };
+
   libxdg_basedir = callPackage ../development/libraries/libxdg-basedir { };
 
   libxkbcommon = libxkbcommon_8;
