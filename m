From: "Longrin Wischnewski" <robberer@freakmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-httpd: add mod_access_compat for compatibility with old httpd-22 configurations
Date: Wed, 12 Nov 2014 12:20:26 +0000
Message-ID: <4959.patch.490232bd2e28@nixpkgs.nixlore.dev>
In-Reply-To: <4959@nixpkgs.nixlore.dev>
References: <4959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4959/commits/490232bd2e288fb2b129ac49df5904631a2d2541
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 1f0729c1b715..5adfb8f0f96a 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -98,6 +98,9 @@ let
       # Authorization: is the user allowed access?
       "authz_user" "authz_groupfile" "authz_host"
 
+      # For compatibility with old configurations, the new module mod_access_compat is provided.
+      (if version24 then "access_compat" else "")
+
       # Other modules.
       "ext_filter" "include" "log_config" "env" "mime_magic"
       "cern_meta" "expires" "headers" "usertrack" /* "unique_id" */ "setenvif"
