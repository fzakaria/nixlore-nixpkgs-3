From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] clamsmtp module: use JoinsNamespaceOf
Date: Sun, 31 Dec 2017 03:11:41 +0000
Message-ID: <33230.patch.5e4fab65b14c@nixpkgs.nixlore.dev>
In-Reply-To: <33230@nixpkgs.nixlore.dev>
References: <33230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33230/commits/5e4fab65b14c561c3e8dd1237a5a8f3326cb1580
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/clamsmtp.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/mail/clamsmtp.nix b/nixos/modules/services/mail/clamsmtp.nix
index bd50e31c31d8..1d576e3cbbe5 100644
--- a/nixos/modules/services/mail/clamsmtp.nix
+++ b/nixos/modules/services/mail/clamsmtp.nix
@@ -91,12 +91,11 @@ in
 
           tempDirectory = mkOption {
             type = types.str;
-            default = "/var/tmp";
+            default = "/tmp";
             description =
               ''
                 Temporary directory that needs to be accessible to both clamd
-                and clamsmtpd. Note that clamd runs by default with
-                PrivateTmp=yes.
+                and clamsmtpd.
               '';
           };
 
@@ -170,6 +169,8 @@ in
           wantedBy = [ "multi-user.target" ];
           script = "exec ${pkgs.clamsmtp}/bin/clamsmtpd -f ${configfile conf}";
           serviceConfig.Type = "forking";
+          serviceConfig.PrivateTmp = "yes";
+          unitConfig.JoinsNamespaceOf = "clamav-daemon.service";
         }
       ) cfg.instances);
     };
