From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telepathy_morse: init at (unstable) 2017-04-14
Date: Wed, 13 Dec 2017 01:05:47 +0000
Message-ID: <32622.patch.c2db9a672b87@nixpkgs.nixlore.dev>
In-Reply-To: <32622@nixpkgs.nixlore.dev>
References: <32622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32622/commits/c2db9a672b87d0edf66b5766849c621c0dfb450a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telepathy/morse/default.nix               | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/telepathy/morse/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/telepathy/morse/default.nix b/pkgs/applications/networking/instant-messengers/telepathy/morse/default.nix
new file mode 100644
index 000000000000..3e7ff2fb0547
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telepathy/morse/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, cmake, qtbase, telepathy, telegram }:
+
+stdenv.mkDerivation rec {
+  name = "telepathy-morse-unstable-${version}";
+  version = "2017-04-14";
+
+  src = fetchFromGitHub {
+    owner = "TelepathyIM";
+    repo = "telepathy-morse";
+    rev = "bf8b134556a20d2d7f1ace03f1f45e2a63bacb6f";
+    sha256 = "07j77il0jim7p2azgpj9vxjhll9qq83c9r0rbkfh0gg9zydp1s51";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ qtbase telepathy telegram ];
+
+  meta = with stdenv.lib; {
+    description = "Telepathy Connection Manager for the Telegram network";
+    homepage = src.meta.homepage;
+    license = licenses.gpl2;
+    maintainers = [ maintainers.jtojnar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89ddc0170849..a39ca9eae310 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17046,6 +17046,8 @@ with pkgs;
 
   telepathy_mission_control = callPackage ../applications/networking/instant-messengers/telepathy/mission-control { };
 
+  telepathy_morse = libsForQt5.callPackage ../applications/networking/instant-messengers/telepathy/morse { };
+
   telepathy_salut = callPackage ../applications/networking/instant-messengers/telepathy/salut {};
 
   telepathy_idle = callPackage ../applications/networking/instant-messengers/telepathy/idle {};
