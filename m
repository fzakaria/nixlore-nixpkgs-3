From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oauth2_proxy: Encode HTML entities in documentation.
Date: Thu, 09 Jun 2016 23:09:37 +0000
Message-ID: <16105.patch.53482964951b@nixpkgs.nixlore.dev>
In-Reply-To: <16105@nixpkgs.nixlore.dev>
References: <16105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16105/commits/53482964951b704b8886f5d25cc9c2440b90f738
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/oauth2_proxy.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/security/oauth2_proxy.nix b/nixos/modules/services/security/oauth2_proxy.nix
index aa962743f855..0d965fe2601f 100644
--- a/nixos/modules/services/security/oauth2_proxy.nix
+++ b/nixos/modules/services/security/oauth2_proxy.nix
@@ -395,7 +395,7 @@ in
       type = types.str;
       default = "127.0.0.1:4180";
       description = ''
-        [http://]<addr>:<port> or unix://<path> to listen on for HTTP clients.
+        [http://]&lt;addr&gt;:&lt;port&gt; or unix://&lt;path&gt; to listen on for HTTP clients.
 
         This module does *not* expose the port by default. If you want this URL
         to be accessible to other machines, please add the port to
@@ -434,7 +434,7 @@ in
       type = types.str;
       default = "/oauth2";
       description = ''
-        The url root path that this proxy should be nested under (e.g. /<oauth2>/sign_in);
+        The url root path that this proxy should be nested under (e.g. /&lt;oauth2&gt;/sign_in);
       '';
     };
 
@@ -465,9 +465,9 @@ in
         type = types.str;
         default = ":443";
         description = ''
-          <addr>:<port> to listen on for HTTPS clients.
+          &lt;addr&gt;:&lt;port&gt; to listen on for HTTPS clients.
 
-          Remember to add <port> to allowedTCPPorts if you want other machines
+          Remember to add &lt;port&gt; to allowedTCPPorts if you want other machines
           to be able to connect to it.
         '';
       };
