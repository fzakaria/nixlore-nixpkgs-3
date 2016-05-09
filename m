From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] add nginx README.txtg
Date: Mon, 09 May 2016 09:37:21 +0000
Message-ID: <15317.patch.9c7e0f26c0d1@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/9c7e0f26c0d12a01d2a83339d0ed4e342023f908
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/nginx.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/flyingcircus/roles/nginx.nix b/nixos/modules/flyingcircus/roles/nginx.nix
index 0dacfe261893..15fc717d65a4 100644
--- a/nixos/modules/flyingcircus/roles/nginx.nix
+++ b/nixos/modules/flyingcircus/roles/nginx.nix
@@ -132,6 +132,16 @@ in
     '';
 
     environment.etc = {
+
+      "local/nginx/README.txt".text = ''
+        Nginx is enabled on this machine.
+
+        Put your site configuration into this directory as `*.conf`. You may
+        add other files, like SSL keys, as well.
+
+        There is an `example-configuration` here.
+      '';
+
       "local/nginx/fastcgi_params".text = ''
         fastcgi_param  QUERY_STRING       $query_string;
         fastcgi_param  REQUEST_METHOD     $request_method;
