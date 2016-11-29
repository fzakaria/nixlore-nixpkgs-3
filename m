From: "Tim Digel" <tim.digel@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] fix/asterisk-module: use /etc/asterisk as configDir
Date: Tue, 29 Nov 2016 10:28:25 +0000
Message-ID: <20788.patch.f53628f27c10@nixpkgs.nixlore.dev>
In-Reply-To: <20788@nixpkgs.nixlore.dev>
References: <20788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20788/commits/f53628f27c102961a0457ee4d8df1952cfbce0c4
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/asterisk.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/asterisk.nix b/nixos/modules/services/networking/asterisk.nix
index 0da195980339..96eb39eb84b7 100644
--- a/nixos/modules/services/networking/asterisk.nix
+++ b/nixos/modules/services/networking/asterisk.nix
@@ -31,13 +31,13 @@ let
       attrNames allConfFiles
     );
 
-    name = "asterisk.etc";
+    name = "asterisk-etc";
 
     # Default asterisk.conf file
     # (Notice that astetcdir will be set to the path of this derivation)
     asteriskConf = ''
       [directories]
-      astetcdir => @out@
+      astetcdir => /etc/asterisk
       astmoddir => ${pkgs.asterisk}/lib/asterisk/modules
       astvarlibdir => /var/lib/asterisk
       astdbdir => /var/lib/asterisk
@@ -203,6 +203,8 @@ in
   config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.asterisk ];
 
+    environment.etc.asterisk.source = asteriskEtc;
+
     users.extraUsers.asterisk =
       { name = asteriskUser;
         group = asteriskGroup;
@@ -242,7 +244,7 @@ in
             # FIXME: This doesn't account for arguments with spaces
             argString = concatStringsSep " " cfg.extraArguments;
           in
-          "${pkgs.asterisk}/bin/asterisk -U ${asteriskUser} -C ${asteriskEtc}/asterisk.conf ${argString} -F";
+          "${pkgs.asterisk}/bin/asterisk -U ${asteriskUser} -C /etc/asterisk/asterisk.conf ${argString} -F";
         Type = "forking";
         PIDFile = "/var/run/asterisk/asterisk.pid";
       };
