From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] QOwnNotes: init at 17.03.08
Date: Wed, 15 Feb 2017 16:14:24 +0000
Message-ID: <22836.patch.613090c8ddd2@nixpkgs.nixlore.dev>
In-Reply-To: <22836@nixpkgs.nixlore.dev>
References: <22836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22836/commits/613090c8ddd297a4e514d068f4e1151de58f3f75
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QOwnNotes is a plain-text file notepad and todo-list manager with markdown support and ownCloud integration. http://www.qownnotes.org
---
 pkgs/applications/misc/qownnotes/default.nix | 41 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/misc/qownnotes/default.nix

diff --git a/pkgs/applications/misc/qownnotes/default.nix b/pkgs/applications/misc/qownnotes/default.nix
new file mode 100644
index 000000000000..f5cc611ea237
--- /dev/null
+++ b/pkgs/applications/misc/qownnotes/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchgit, qtbase, qtscript, qtxmlpatterns, qtquickcontrols
+, makeQtWrapper
+}:
+
+let
+  version = "17.03.08";
+in
+stdenv.mkDerivation {
+  name = "qownnotes-${version}";
+
+  # needs git submodules, so can't use fetchFromGitHub
+  src = fetchgit {
+    rev = "refs/tags/linux-b2844-162834";
+    url = "https://github.com/pbek/QOwnNotes";
+    sha256 = "1s38phw71mxwjpz0bk3apyrmf0jafd1ggh4f821rnshld8kapchr";
+  };
+
+  buildInputs = [ qtbase qtscript qtxmlpatterns qtquickcontrols ];
+  nativeBuildInputs = [ makeQtWrapper ];
+
+  configurePhase = ''
+    runHook preConfigure
+    cd src
+    qmake -makefile $qmakeFlags PREFIX=$out
+    runHook postConfigure
+  '';
+
+  # NIX_PROFILES may contain an older libqminimal.so remove system-path from NIX_PROFILES
+  postInstall = ''
+    wrapQtProgram "$out/bin/QOwnNotes" \
+       --set NIX_PROFILES "/nix/var/nix/profiles/default $HOME/.nix-profile"
+  '';
+
+  meta = with stdenv.lib;
+    { description = "An open source notepad with markdown support and todo list manager";
+      homepage = https://www.qownnotes.org/;
+      license = licenses.gpl2;
+      platforms = qtbase.meta.platforms;
+      maintainers = [ maintainers.vandenoever ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86205f329f04..0d0bf0385a28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3654,6 +3654,8 @@ with pkgs;
 
   qjoypad = callPackage ../tools/misc/qjoypad { };
 
+  qownnotes = qt5.callPackage ../applications/misc/qownnotes { };
+
   qpdf = callPackage ../development/libraries/qpdf { };
 
   qprint = callPackage ../tools/text/qprint { };
