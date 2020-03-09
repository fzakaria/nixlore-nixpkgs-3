From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! nixos/gerrit: init
Date: Mon, 09 Mar 2020 11:14:50 +0000
Message-ID: <82137.patch.bbb1dac0dfeb@nixpkgs.nixlore.dev>
In-Reply-To: <82137@nixpkgs.nixlore.dev>
References: <82137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82137/commits/bbb1dac0dfebf6139ba6fa6d303e926fad566450
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* the module option only accepts strings as values
* make sure to also remove the plugins when it's a folder
---
 nixos/modules/services/misc/gerrit.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/gerrit.nix b/nixos/modules/services/misc/gerrit.nix
index e742d0b637f1..cf124f516507 100644
--- a/nixos/modules/services/misc/gerrit.nix
+++ b/nixos/modules/services/misc/gerrit.nix
@@ -119,7 +119,7 @@ in
       gerrit = {
         inherit (cfg) basePath canonicalWebUrl;
       };
-      httpd.inheritChannel = true;
+      httpd.inheritChannel = "true";
       # TODO(edef): support SSH properly
       sshd.listenAddress = "off";
       cache.directory = "/var/cache/gerrit";
@@ -166,7 +166,7 @@ in
         EOF
 
         if [ "$(readlink -f plugins)" != ${pluginDir} ]; then
-          rm -f plugins
+          rm -rf plugins
           ln -s ${pluginDir} plugins
         fi
       '';
