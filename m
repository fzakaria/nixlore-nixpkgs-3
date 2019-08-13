From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: fix failure to serve on aliases with regex captures
Date: Tue, 13 Aug 2019 11:36:37 +0000
Message-ID: <66532.rc313349222@nixpkgs.nixlore.dev>
In-Reply-To: <66532@nixpkgs.nixlore.dev>
References: <66532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66532#discussion_r313349222
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/nix-etag-1.16.0.patch b/pkgs/servers/http/nginx/nix-etag-1.16.0.patch
> @@ -0,0 +1,163 @@
> [...]
> ++        ngx_memcpy(etag->value.data, ptr1, etag->value.len);
> ++        ngx_free(real);
> ++    } else {
> ++        etag->value.data = ngx_pnalloc(r->pool, NGX_OFF_T_LEN + NGX_TIME_T_LEN + 3);
> ++
> ++        if (etag->value.data == NULL) {
> ++            etag->hash = 0;
> ++            return NGX_ERROR;

Memleak: `ngx_free(real);`

Addendum: The reason why this could memleak is when `real` is not NULL but it's not pointing to the Nix store.
