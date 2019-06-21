From: "Josh Steadmon" <josh@steadmon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fail2ban: fix dovecot filter's journalmatch
Date: Fri, 21 Jun 2019 03:39:18 +0000
Message-ID: <63600.patch.90aa42b6830a@nixpkgs.nixlore.dev>
In-Reply-To: <63600@nixpkgs.nixlore.dev>
References: <63600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63600/commits/90aa42b6830acd2d920f6688a3db0d9642dc1453
X-GitHub-Login: steadmon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dovecot filter config distributed with fail2ban watches for log
entries with a journalmatch filter of "_SYSTEMD_UNIT=dovecot.service",
but NixOS's Dovecot runs as dovecot2.service. Fix the journalmatch
config to match NixOS's Dovecot.
---
 pkgs/tools/security/fail2ban/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
index 6b1d8e6c4f88..296080cbd8e7 100644
--- a/pkgs/tools/security/fail2ban/default.nix
+++ b/pkgs/tools/security/fail2ban/default.nix
@@ -21,6 +21,9 @@ pythonPackages.buildPythonApplication {
         --replace /usr/sbin/sendmail sendmail \
         --replace /usr/bin/whois whois
     done
+
+    substituteInPlace config/filter.d/dovecot.conf \
+      --replace dovecot.service dovecot2.service
   '';
 
   doCheck = false;
