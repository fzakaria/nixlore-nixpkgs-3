From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] electrum: refactor sed call
Date: Tue, 31 Mar 2015 20:34:17 +0000
Message-ID: <7110.patch.cd93196859da@nixpkgs.nixlore.dev>
In-Reply-To: <7110@nixpkgs.nixlore.dev>
References: <7110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7110/commits/cd93196859daba77bbef51000c18a01a0a47e098
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 1a579e905219..28e2a5d5752f 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -33,7 +33,7 @@ pythonPackages.buildPythonPackage rec {
 
   preInstall = ''
     mkdir -p $out/share
-    sed -i 's@usr_share = .*@usr_share = os.getenv("out")+"/share"@' setup.py
+    sed -i 's,\(usr_share\) = .*,\1 = os.getenv("out")+"/share",' setup.py
     pyrcc4 icons.qrc -o gui/qt/icons_rc.py
   '';
 
