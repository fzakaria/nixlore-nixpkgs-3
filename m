From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] clamsmtp module: depend on clamav-daemon
Date: Sun, 31 Dec 2017 03:11:42 +0000
Message-ID: <33230.patch.045026ace607@nixpkgs.nixlore.dev>
In-Reply-To: <33230@nixpkgs.nixlore.dev>
References: <33230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33230/commits/045026ace60756397704783517c49ef623d2b3ff
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/clamsmtp.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/mail/clamsmtp.nix b/nixos/modules/services/mail/clamsmtp.nix
index 1d576e3cbbe5..8f4f39aa7288 100644
--- a/nixos/modules/services/mail/clamsmtp.nix
+++ b/nixos/modules/services/mail/clamsmtp.nix
@@ -168,6 +168,8 @@ in
           description = "ClamSMTP instance ${toString i}";
           wantedBy = [ "multi-user.target" ];
           script = "exec ${pkgs.clamsmtp}/bin/clamsmtpd -f ${configfile conf}";
+          after = [ "clamav-daemon.service" ];
+          requires = [ "clamav-daemon.service" ];
           serviceConfig.Type = "forking";
           serviceConfig.PrivateTmp = "yes";
           unitConfig.JoinsNamespaceOf = "clamav-daemon.service";
