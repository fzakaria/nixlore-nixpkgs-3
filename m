From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: /var/spool/nginx/proxy_temp/2/03/0000000032" failed (13: Permission denied)
Date: Wed, 17 Nov 2021 11:49:26 +0000
Message-ID: <87698.c971505170@nixpkgs.nixlore.dev>
In-Reply-To: <87698@nixpkgs.nixlore.dev>
References: <87698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87698#issuecomment-971505170
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aopom check this fix variant:
```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index be589e42ddd..89a0523e6c5 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -829,6 +829,10 @@ in
       }
     ];

+    systemd.tmpfiles.rules = [
+      "Z '/var/cache/nginx' 0750 ${cfg.user} ${cfg.group} -"
+    ];
+
     systemd.services.nginx = {
       description = "Nginx Web Server";
       wantedBy = [ "multi-user.target" ];

```
