From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: fix loading plugins in doveadm
Date: Wed, 30 Dec 2026 00:48:31 +0000
Message-ID: <609225.patch.db05e61bfb8f@nixpkgs.nixlore.dev>
In-Reply-To: <609225@nixpkgs.nixlore.dev>
References: <609225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609225/commits/db05e61bfb8f8c1e2da8dd9a727f28da496037a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doveadm does not respect the plugin path from configuration.
This patch sets the plugin search path to the current environment
allowing plugins to be found.

(cherry picked from commit 5ac341e9395967be85a8d5004cf64a584d6d50f6)
---
 .../by-name/do/dovecot/load-extended-modules.patch | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/do/dovecot/load-extended-modules.patch b/pkgs/by-name/do/dovecot/load-extended-modules.patch
index b568a2661e53..66cfe2bbb207 100644
--- a/pkgs/by-name/do/dovecot/load-extended-modules.patch
+++ b/pkgs/by-name/do/dovecot/load-extended-modules.patch
@@ -10,3 +10,17 @@ index e0a0a5b..a7fd725 100644
 +#define CONFIG_MODULE_DIR "/run/current-system/sw/lib/dovecot/modules/settings"
  
  #define IS_WHITE(c) ((c) == ' ' || (c) == '\t')
+
+diff --git a/src/doveadm/doveadm-util.c
+ib/src/doveadm/doveadm-util.cndex e0a0a5b..a7fd725 100644
+--- a/src/doveadm/doveadm-util.c
++++ b/src/doveadm/doveadm-util.c
+@@ -19,6 +19,8 @@
+ #include <sys/stat.h>
+ #include <ctype.h>
+ 
++#define DOVEADM_MODULEDIR "/run/current-system/sw/lib/dovecot/modules/doveadm"
++
+ bool doveadm_verbose = FALSE, doveadm_debug = FALSE, doveadm_server = FALSE;
+ static struct module *modules = NULL;
+ 
