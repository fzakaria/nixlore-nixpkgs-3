From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: fix failure to serve on aliases with regex captures
Date: Thu, 15 Aug 2019 15:36:35 +0000
Message-ID: <66532.rc314368917@nixpkgs.nixlore.dev>
In-Reply-To: <66532.rc314256301@nixpkgs.nixlore.dev>
References: <66532@nixpkgs.nixlore.dev> <66532.rc314256301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66532#discussion_r314368917
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/nix-etag-1.x.patch b/pkgs/servers/http/nginx/nix-etag-1.x.patch
> @@ -0,0 +1,167 @@
> [...]
> ++
> ++        ngx_memcpy(etag->value.data, ptr1, etag->value.len);
> ++    } else {
> ++        etag->value.data = ngx_pnalloc(r->pool, NGX_OFF_T_LEN + NGX_TIME_T_LEN + 3);
> ++
> ++        if (etag->value.data == NULL) {
> ++            etag->hash = 0;
> ++            if (real != NULL) ngx_free(real);

`ngx_free` is just an alias for `free` of the corresponding C library, from http://www.open-std.org/JTC1/SC22/wg14/www/docs/n1124.pdf section 7.20.3.2:

> If ptr is a null pointer, no action occurs.

So we don't need to do explicit checks like this.
