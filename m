From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] webcamoid:init at 8.1.0
Date: Sat, 02 Jun 2018 23:16:14 +0000
Message-ID: <41398.patch.7503205aaebb@nixpkgs.nixlore.dev>
In-Reply-To: <41398@nixpkgs.nixlore.dev>
References: <41398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41398/commits/7503205aaebb1d1ad9c5213444bebb96c760c43f
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/webcamoid/default.nix            | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/graphics/webcamoid/default.nix

diff --git a/pkgs/applications/graphics/webcamoid/default.nix b/pkgs/applications/graphics/webcamoid/default.nix
new file mode 100644
index 000000000000..9ae4b71c0cd9
--- /dev/null
+++ b/pkgs/applications/graphics/webcamoid/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, qtbase, qtdeclarative, qtsvg
+, qtquickcontrols, qtquickcontrols2
+, libav, libpulseaudio, fetchFromGitHub
+, qmake
+}:
+stdenv.mkDerivation rec{
+  name = "webcamoid-${version}";
+  version = "8.1.0";
+  src = fetchFromGitHub {
+    owner = "webcamoid";
+    repo = "webcamoid";
+    rev = "${version}";
+    sha256 = "1vlga3ssqrqraimb58y4xnb35p10ichrnab8f5rqpyk8661hy9mx";
+  };
+  buildInputs = [
+    qtbase qtdeclarative qtsvg
+    qtquickcontrols qtquickcontrols2
+    libav libpulseaudio
+  ];
+  nativeBuildInputs = [ qmake ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34fd1a7672be..efd61c250148 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18578,6 +18578,8 @@ with pkgs;
 
   webtorrent_desktop = callPackage ../applications/video/webtorrent_desktop {};
 
+  webcamoid =  libsForQt5.callPackage ../applications/graphics/webcamoid {};
+  
   weechat = callPackage ../applications/networking/irc/weechat {
     inherit (darwin) libobjc;
     inherit (darwin) libresolv;
