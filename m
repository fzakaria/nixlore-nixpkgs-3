From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsForQt5.telegram: init at (unstable) 2017-11-12
Date: Wed, 13 Dec 2017 01:05:46 +0000
Message-ID: <32622.patch.a16f41696ef4@nixpkgs.nixlore.dev>
In-Reply-To: <32622@nixpkgs.nixlore.dev>
References: <32622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32622/commits/a16f41696ef4ec1758c95ab6c0ebebf2f9895113
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telegram-qt/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-qt/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-qt/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-qt/default.nix
new file mode 100644
index 000000000000..4b989b4eee76
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-qt/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, cmake, qtbase, qtdeclarative, openssl, zlib }:
+
+stdenv.mkDerivation rec {
+  name = "telegram-qt-unstable-${version}";
+  version = "2017-11-12";
+
+  src = fetchFromGitHub {
+    owner = "Kaffeine";
+    repo = "telegram-qt";
+    rev = "71c722f05983883b30f9f6ae7aa8e39d0b514c10";
+    sha256 = "1d21pi67a6347117w9pqqrzgyahhxmp3ri4yacn7dny2pb4pwqmb";
+  };
+
+  buildInputs = [ qtbase qtdeclarative openssl zlib ];
+  nativeBuildInputs = [ cmake ];
+
+  meta = with stdenv.lib; {
+    description = " Qt-based library for Telegram network";
+    homepage = src.meta.homepage;
+    license = licenses.lgpl21;
+    maintainers = [ maintainers.jtojnar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 944cdcda8faf..89ddc0170849 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10641,6 +10641,8 @@ with pkgs;
 
     telepathy = callPackage ../development/libraries/telepathy/qt { };
 
+    telegram = callPackage ../applications/networking/instant-messengers/telegram/telegram-qt { };
+
     vlc = lowPrio (callPackage ../applications/video/vlc {
       qt4 = null;
       withQt5 = true;
