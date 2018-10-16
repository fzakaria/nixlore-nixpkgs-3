From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Tue, 16 Oct 2018 11:51:22 +0000
Message-ID: <48337.rc225505626@nixpkgs.nixlore.dev>
In-Reply-To: <48337.patch.1f24685d93e9@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev> <48337.patch.1f24685d93e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#discussion_r225505626
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/nix-etag-1.15.4.patch b/pkgs/servers/http/nginx/nix-etag-1.15.4.patch
> @@ -0,0 +1,87 @@
> [...]
> +     ngx_str_set(&etag->key, "ETag");
> +
> +-    etag->value.data = ngx_pnalloc(r->pool, NGX_OFF_T_LEN + NGX_TIME_T_LEN + 3);
> +-    if (etag->value.data == NULL) {
> +-        etag->hash = 0;
> +-        return NGX_ERROR;
> +-    }
> ++    real = ngx_realpath(clcf->root.data, NULL);

If `clcf->root.data` starts with `/nix/store/`, does this actually mean that the current request is a static file inside that root?  Can you break it using the `alias` directive?  (From my cursory reading of the nginx source code, `proxy_pass` seems to be fine since it bypasses this method entirely.)
```nginx
root /nix/store/...;

location /foo {
  alias /srv/foo;
}
```
