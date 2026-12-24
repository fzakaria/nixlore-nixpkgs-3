From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] nixos/nsswitch: remove incorrect documentation
Date: Thu, 24 Dec 2026 09:06:02 +0000
Message-ID: <606823.patch.78c00472f4fc@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/78c00472f4fce131a06aaf0c4a53d49c9c22fb36
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090602.nZtfce0QEJnjyhiEICUCsc1u9dY7rz9ps6Rm7WFGXSI@z>

Some options incorrectly stated that they would only take effect if nscd
was enabled, though the nscd protocol didn't even handle them.
---
 nixos/modules/config/nsswitch.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
index 797d2422e27c..9b4438c833fb 100644
--- a/nixos/modules/config/nsswitch.nix
+++ b/nixos/modules/config/nsswitch.nix
@@ -56,8 +56,6 @@
           List of shadow entries to configure in {file}`/etc/nsswitch.conf`.
 
           Note that "files" is always prepended.
-
-          This option only takes effect if nscd is enabled.
         '';
         default = [ ];
       };
@@ -68,8 +66,6 @@
           List of sudoers entries to configure in {file}`/etc/nsswitch.conf`.
 
           Note that "files" is always prepended.
-
-          This option only takes effect if nscd is enabled.
         '';
         default = [ ];
       };
@@ -133,7 +129,7 @@
       {
         assertion = config.system.nssModules.path != "" -> config.services.nscd.enable;
         message = ''
-          Loading NSS modules from system.nssModules (${config.system.nssModules.path}),
+          Loading most NSS modules from system.nssModules (${config.system.nssModules.path})
           requires services.nscd.enable being set to true.
 
           If disabling nscd is really necessary, it is possible to disable loading NSS modules
@@ -142,8 +138,7 @@
       }
     ];
 
-    # Name Service Switch configuration file.  Required by the C
-    # library.
+    # Name Service Switch configuration file. Required by the C library.
     environment.etc."nsswitch.conf".text = ''
       passwd:    ${lib.concatStringsSep " " config.system.nssDatabases.passwd}
       group:     ${lib.concatStringsSep " " config.system.nssDatabases.group}
