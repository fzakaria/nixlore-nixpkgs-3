From: "Tim Digel" <tim.digel@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] fix/asterisk-module: add reload; do not restart unit
Date: Tue, 29 Nov 2016 10:28:26 +0000
Message-ID: <20788.patch.4fbcb93b2f6f@nixpkgs.nixlore.dev>
In-Reply-To: <20788@nixpkgs.nixlore.dev>
References: <20788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20788/commits/4fbcb93b2f6f2cacaedb5710e8edcccbfb9bc494
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/asterisk.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/asterisk.nix b/nixos/modules/services/networking/asterisk.nix
index 96eb39eb84b7..5c71a1d8ddae 100644
--- a/nixos/modules/services/networking/asterisk.nix
+++ b/nixos/modules/services/networking/asterisk.nix
@@ -225,6 +225,9 @@ in
 
       wantedBy = [ "multi-user.target" ];
 
+      # Do not restart, to avoid disruption of running calls. Restart unit by yourself!
+      restartIfChanged = false;
+
       preStart = ''
         # Copy skeleton directory tree to /var
         for d in '${varlibdir}' '${spooldir}' '${logdir}'; do
@@ -245,6 +248,8 @@ in
             argString = concatStringsSep " " cfg.extraArguments;
           in
           "${pkgs.asterisk}/bin/asterisk -U ${asteriskUser} -C /etc/asterisk/asterisk.conf ${argString} -F";
+        ExecReload = ''${pkgs.asterisk}/bin/asterisk -x "core reload"
+          '';
         Type = "forking";
         PIDFile = "/var/run/asterisk/asterisk.pid";
       };
