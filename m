From: "Paul Wilson" <paul@permutive.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitit service: check null github auth options
Date: Thu, 10 Sep 2015 14:54:09 +0000
Message-ID: <9778.patch.d2ca8b4079a2@nixpkgs.nixlore.dev>
In-Reply-To: <9778@nixpkgs.nixlore.dev>
References: <9778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9778/commits/d2ca8b4079a2c5c31e519d70b797971825ebd2b1
X-GitHub-Login: statusfailed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitit.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/gitit.nix b/nixos/modules/services/misc/gitit.nix
index d5ad4faa6fe6..8e9e761b6092 100644
--- a/nixos/modules/services/misc/gitit.nix
+++ b/nixos/modules/services/misc/gitit.nix
@@ -625,12 +625,12 @@ video/x-ms-wmx  wmx
     xss-sanitize: ${toYesNo cfg.xssSanitize}
 
     [Github]
-    oauthclientid: ${cfg.oauthClientId}
-    oauthclientsecret: ${cfg.oauthClientSecret}
-    oauthcallback: ${cfg.oauthCallback}
-    oauthauthorizeendpoint: ${cfg.oauthAuthorizeEndpoint}
-    oauthaccesstokenendpoint: ${cfg.oauthAccessTokenEndpoint}
-    github-org: ${cfg.githubOrg}
+    oauthclientid: ${toString cfg.oauthClientId}
+    oauthclientsecret: ${toString cfg.oauthClientSecret}
+    oauthcallback: ${toString cfg.oauthCallback}
+    oauthauthorizeendpoint: ${toString cfg.oauthAuthorizeEndpoint}
+    oauthaccesstokenendpoint: ${toString cfg.oauthAccessTokenEndpoint}
+    github-org: ${toString cfg.githubOrg}
   '';
 
 in
