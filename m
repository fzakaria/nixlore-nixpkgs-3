From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grsecurity: enable GRKERNSEC_NO_SIMULT_CONNECT by default
Date: Tue, 11 Nov 2014 12:27:39 +0000
Message-ID: <4937.patch.7db767c669fa@nixpkgs.nixlore.dev>
In-Reply-To: <4937@nixpkgs.nixlore.dev>
References: <4937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4937/commits/7db767c669fa31c5ec8f8eebaabe5989ffc903af
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option disables a "feature" that allows to TCP clients to connect with
each other. I am unaware of any legitimate use-case for this ability.
---
 pkgs/build-support/grsecurity/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/grsecurity/default.nix b/pkgs/build-support/grsecurity/default.nix
index e268c046ac63..1a16295059f2 100644
--- a/pkgs/build-support/grsecurity/default.nix
+++ b/pkgs/build-support/grsecurity/default.nix
@@ -14,6 +14,7 @@ let
       restrictProcWithGroup = true;
       unrestrictProcGid = 121; # Ugh, an awful hack. See grsecurity NixOS gid
       disableRBAC = false;
+      disableSimultConnect = true;
       verboseVersion = false;
       kernelExtraConfig = "";
     } // grsecOptions.config;
@@ -107,6 +108,7 @@ let
         GRKERNSEC_SYSCTL ${boolToKernOpt cfg.config.sysctl}
         GRKERNSEC_CHROOT_CHMOD ${boolToKernOpt cfg.config.denyChrootChmod}
         GRKERNSEC_NO_RBAC ${boolToKernOpt cfg.config.disableRBAC}
+        GRKERNSEC_NO_SIMULT_CONNECT ${boolToKernOpt cfg.config.disableSimultConnect}
         ${restrictLinks}
 
         ${cfg.config.kernelExtraConfig}
