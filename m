From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.tt-rss: nginx presents all PHP as blank pages & 200 OK
Date: Wed, 05 Jul 2017 12:39:54 +0000
Message-ID: <27048.c313090873@nixpkgs.nixlore.dev>
In-Reply-To: <27048@nixpkgs.nixlore.dev>
References: <27048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27048#issuecomment-313090873
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are able could you try testing with this modification applied:

```diff
diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 5193814da7..98b6f19e2f 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -481,7 +481,6 @@ let
             fastcgi_split_path_info ^(.+\.php)(/.+)$;
             fastcgi_pass unix:${phpfpmSocketName};
             fastcgi_index index.php;
-            fastcgi_param SCRIPT_FILENAME ${cfg.root}/$fastcgi_script_name;
           '';
         };
       };
```

With that in place it starts producing output for me:

```
Unable to connect to database (as tt_rss to localhost, database tt_rss):Unable to connect to database (as tt_rss to localhost, database tt_rss):
```

however I have not tested any further.

I believe the relevant comment is https://github.com/NixOS/nixpkgs/pull/18047#discussion-diff-76527874 As noted `fastcgi.conf` is included by default in `http` scope however as per [nginx documentation](http://nginx.org/en/docs/http/ngx_http_fastcgi_module.html#fastcgi_param):

> These directives are inherited from the previous level if and only if there are no fastcgi_param directives defined on the current level.

so due to the inclusion of ` fastcgi_param SCRIPT_FILENAME ${cfg.root}/$fastcgi_script_name;` they wouldn't be inherited. If my understanding is correct there shouldn't be a need to set it here as it is already set within `fastcgi.conf`.

Again I have not tested any further (I have no personal interest in using this service).

The above applies to NixOS 17.03, I haven't verified against master.
