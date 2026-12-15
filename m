From: "DOCtorActoAntohich" <doctoractoantohich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: fix incorrect optional argument
Date: Tue, 15 Dec 2026 13:36:39 +0000
Message-ID: <602776.patch.3cca6260ded6@nixpkgs.nixlore.dev>
In-Reply-To: <602776@nixpkgs.nixlore.dev>
References: <602776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602776/commits/3cca6260ded6618e8f99edb6ccfee83d3c0803bf
X-GitHub-Login: DOCtorActoAntohich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simply moved out the backslash and formatted...
---
 pkgs/applications/virtualization/docker/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index e3cd0c253105..c8ee7e02d178 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -355,9 +355,11 @@ let
         + ''
 
           makeWrapper $out/libexec/docker/docker $out/bin/docker \
-            ${lib.optionalString (
-              dockerCliPluginsDirs != ""
-            ) ''--prefix DOCKER_CLI_PLUGIN_DIRS : ${dockerCliPluginsDirs} \''}
+            ${
+              lib.optionalString (
+                dockerCliPluginsDirs != ""
+              ) "--prefix DOCKER_CLI_PLUGIN_DIRS : ${dockerCliPluginsDirs}"
+            } \
             --prefix PATH : "$out/libexec/docker"
         ''
         + lib.optionalString (!clientOnly) ''
