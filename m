From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oauth2_proxy: use explicit upstream default for setXauthrequest
Date: Mon, 16 Apr 2018 12:13:53 +0000
Message-ID: <39002.patch.048c991eb034@nixpkgs.nixlore.dev>
In-Reply-To: <39002@nixpkgs.nixlore.dev>
References: <39002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39002/commits/048c991eb0344c368ba9b29e0168faf8b2aff9f7
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/oauth2_proxy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/oauth2_proxy.nix b/nixos/modules/services/security/oauth2_proxy.nix
index cf41625d16c8..433d97c2a7d7 100644
--- a/nixos/modules/services/security/oauth2_proxy.nix
+++ b/nixos/modules/services/security/oauth2_proxy.nix
@@ -508,9 +508,9 @@ in
 
     setXauthrequest = mkOption {
       type = types.nullOr types.bool;
-      default = null;
+      default = false;
       description = ''
-        Set X-Auth-Request-User and X-Auth-Request-Email response headers (useful in Nginx auth_request mode).
+        Set X-Auth-Request-User and X-Auth-Request-Email response headers (useful in Nginx auth_request mode). Setting this to 'null' means using the upstream default (false).
       '';
     };
 
