From: "Yury G. Kudryashov" <urkud@urkud.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsyncthingtray: fix compile with Qt 5.11
Date: Sun, 08 Jul 2018 00:03:28 +0000
Message-ID: <43158.patch.9553dac68cdd@nixpkgs.nixlore.dev>
In-Reply-To: <43158@nixpkgs.nixlore.dev>
References: <43158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43158/commits/9553dac68cdd2a3ec4f51db27cbda404ec36e849
X-GitHub-Login: urkud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qsyncthingtray/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/qsyncthingtray/default.nix b/pkgs/applications/misc/qsyncthingtray/default.nix
index 6ae8f380fe28..9f63a86f0fb4 100644
--- a/pkgs/applications/misc/qsyncthingtray/default.nix
+++ b/pkgs/applications/misc/qsyncthingtray/default.nix
@@ -28,6 +28,10 @@ mkDerivation rec {
     name = "support_native_browser.patch";
     url = "https://patch-diff.githubusercontent.com/raw/sieren/QSyncthingTray/pull/225.patch";
     sha256 = "0w665xdlsbjxs977pdpzaclxpswf7xys1q3rxriz181lhk2y66yy";
+  }) (fetchpatch {
+    name = "fix-compile-qt-5-11.patch";
+    url = https://github.com/sieren/QSyncthingTray/commit/849061e5edd694513ea93424423cd34752d309e2.patch;
+    sha256 = "11r24bzp1w18mmgvqplaws8699zpw69f3nvcdfz32f2hvdc7dsks";
   }) ] ++ lib.optional (!preferQWebView && !preferNative) ./qsyncthingtray-0.5.8-qt-5.6.3.patch;
 
   postPatch = ''
