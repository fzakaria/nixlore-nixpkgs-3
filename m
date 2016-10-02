From: "Ignat Loskutov" <loskutov@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zsh-syntax-highlighting: init at 0.4.1
Date: Sun, 02 Oct 2016 22:15:28 +0000
Message-ID: <19179.patch.a5a5ae616c96@nixpkgs.nixlore.dev>
In-Reply-To: <19179@nixpkgs.nixlore.dev>
References: <19179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19179/commits/a5a5ae616c96e665a25eb109a5d205122bd764a3
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zsh-syntax-highlighting/default.nix       | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/shells/zsh-syntax-highlighting/default.nix

diff --git a/pkgs/shells/zsh-syntax-highlighting/default.nix b/pkgs/shells/zsh-syntax-highlighting/default.nix
new file mode 100644
index 000000000000..23a2377d581d
--- /dev/null
+++ b/pkgs/shells/zsh-syntax-highlighting/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, zsh }:
+
+let
+
+  pkgName = "zsh-syntax-highlighting";
+  version = "0.4.1";
+
+in
+
+stdenv.mkDerivation rec {
+  name = "${pkgName}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/zsh-users/${pkgName}/archive/${version}.tar.gz";
+    sha256 = "15sih7blqz11d8wdybx38d91vgcq9jg3q0205r26138si0g9q6wp";
+  };
+
+  buildInputs = [ zsh ];
+
+  installFlags="PREFIX=$(out)";
+
+  meta = with stdenv.lib; {
+    description = "Fish shell like syntax highlighting for Zsh";
+    homepage = "https://github.com/zsh-users/zsh-syntax-highlighting";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.loskutov ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d6a1d44ae9db..454202cecd3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4337,6 +4337,8 @@ in
 
   zsh-navigation-tools = callPackage ../tools/misc/zsh-navigation-tools { };
 
+  zsh-syntax-highlighting = callPackage ../shells/zsh-syntax-highlighting { };
+
   zstd = callPackage ../tools/compression/zstd { };
 
   zsync = callPackage ../tools/compression/zsync { };
