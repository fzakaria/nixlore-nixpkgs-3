From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] module auditd: unbreak ordering cycle on basic.target/start #11864
Date: Sun, 23 Jul 2017 07:07:22 +0000
Message-ID: <27577.patch.056354bb26ca@nixpkgs.nixlore.dev>
In-Reply-To: <27577@nixpkgs.nixlore.dev>
References: <27577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27577/commits/056354bb26ca61e370b216e895080742cfd60f36
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

auditd creates an ordering cycle by adding wantedBy = [ "basic.target" ],
because of this the job job systemd-update-utmp.service/start is deleted.

adding unitConfig.DefaultDependencies = false; to the auditd service unbreaks the cycle.
---
 nixos/modules/security/auditd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
index 319dce9a6c55..6abac244dac2 100644
--- a/nixos/modules/security/auditd.nix
+++ b/nixos/modules/security/auditd.nix
@@ -13,6 +13,7 @@ with lib;
       unitConfig = {
         ConditionVirtualization = "!container";
         ConditionSecurity = [ "audit" ];
+        DefaultDependencies = false;
       };
 
       path = [ pkgs.audit ];
