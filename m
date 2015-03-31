From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] electrum: only generate icons in qt4 enabled builds
Date: Tue, 31 Mar 2015 20:34:18 +0000
Message-ID: <7110.patch.9d773e6152af@nixpkgs.nixlore.dev>
In-Reply-To: <7110@nixpkgs.nixlore.dev>
References: <7110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7110/commits/9d773e6152af82cfb1a7f3c91896f252e63e5635
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 28e2a5d5752f..2ff8ed1fca9d 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -34,7 +34,9 @@ pythonPackages.buildPythonPackage rec {
   preInstall = ''
     mkdir -p $out/share
     sed -i 's,\(usr_share\) = .*,\1 = os.getenv("out")+"/share",' setup.py
-    pyrcc4 icons.qrc -o gui/qt/icons_rc.py
+    ${stdenv.lib.optionalString enableQt4 ''
+      pyrcc4 icons.qrc -o gui/qt/icons_rc.py
+    ''}
   '';
 
   meta = with stdenv.lib; {
