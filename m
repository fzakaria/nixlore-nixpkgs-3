From: "_" <a@b.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pplatex: init at unstable-2015-09-14
Date: Fri, 15 Nov 2019 15:46:00 +0000
Message-ID: <73461.patch.3077042080c4@nixpkgs.nixlore.dev>
In-Reply-To: <73461@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461/commits/3077042080c488ec1a51a939ae690461f5d21e88
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/pplatex/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/typesetting/tex/pplatex/default.nix

diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
new file mode 100644
index 000000000000..2bf92f4d4638
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/pplatex/default.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkgconfig,
+  pcre,
+} :
+  stdenv.mkDerivation rec {
+    pname = "pplatex";
+    version = "unstable-2015-09-14";
+
+    src = fetchFromGitHub {
+      owner = "stefanhepp";
+      repo = "pplatex";
+      rev = "5cec891ad6aec0115081cdd114ae1cc4f1ed7c06";
+      sha256 = "0wrkkbz6b6x91650nm8gccz7xghlp7b1i31fxwalz9xw3py9xygb";
+    };
+
+    nativeBuildInputs =
+    [
+      cmake
+      pkgconfig
+    ];
+
+    buildInputs =
+    [
+      pcre
+    ];
+
+    installPhase = ''
+      runHook preInstall
+      install -Dm555 src/pplatex "$out"/bin/pplatex
+      runHook postInstall
+    '';
+    
+
+    meta = with stdenv.lib; {
+      description = "A tool to reformat the output of latex and friends into readable messages";
+      homepage = "https://github.com/stefanhepp/pplatex";
+      license = licenses.gpl3Plus;
+      maintainers = [ maintainers.srgom ];
+      platforms = platforms.linux;
+    };
+  }
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbcdb3cf4a1e..1129f938e281 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5740,6 +5740,8 @@ in
 
   ppl = callPackage ../development/libraries/ppl { };
 
+  pplatex = callPackage ../tools/typesetting/tex/pplatex { };
+
   ppp = callPackage ../tools/networking/ppp { };
 
   pptp = callPackage ../tools/networking/pptp {};
