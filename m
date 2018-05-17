From: "Tristan Helmich" <fadenb@utzutzutz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat service: fix webapps default option
Date: Thu, 17 May 2018 11:09:10 +0000
Message-ID: <40657.patch.b5854b7c1aab@nixpkgs.nixlore.dev>
In-Reply-To: <40657@nixpkgs.nixlore.dev>
References: <40657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40657/commits/b5854b7c1aab98dd418645910172494579a56043
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old package tomcat.webapps does not exist
---
 nixos/modules/services/web-servers/tomcat.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
index aa94e0e976c9..5abbbf090598 100644
--- a/nixos/modules/services/web-servers/tomcat.nix
+++ b/nixos/modules/services/web-servers/tomcat.nix
@@ -109,8 +109,8 @@ in
 
       webapps = mkOption {
         type = types.listOf types.package;
-        default = [ tomcat.webapps ];
-        defaultText = "[ tomcat.webapps ]";
+        default = [ tomcat85.webapps ];
+        defaultText = "[ tomcat85.webapps ]";
         description = "List containing WAR files or directories with WAR files which are web applications to be deployed on Tomcat";
       };
 
