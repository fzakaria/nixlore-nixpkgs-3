From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] qt5.qtspeech: propagate qtbase
Date: Sat, 12 Dec 2026 15:20:33 +0000
Message-ID: <601400.patch.ba0346c648e6@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/ba0346c648e689ea92b6842a1bf751a8574e0c00
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152033.M3lGWMRCMRldOfMUQEn5GdoUhbXnecZFO2gc-VN_Eg4@z>

---
 pkgs/development/libraries/qt-5/modules/qtspeech.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtspeech.nix b/pkgs/development/libraries/qt-5/modules/qtspeech.nix
index 6678b9f7a2ca..9e26d830e1a5 100644
--- a/pkgs/development/libraries/qt-5/modules/qtspeech.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtspeech.nix
@@ -1,6 +1,7 @@
 {
   lib,
   qtModule,
+  qtbase,
   stdenv,
   speechd-minimal,
   pkg-config,
@@ -8,6 +9,7 @@
 
 qtModule {
   pname = "qtspeech";
+  propagatedBuildInputs = [ qtbase ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ speechd-minimal ];
   nativeBuildInputs = [ pkg-config ];
   outputs = [
