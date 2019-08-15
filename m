From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: fix failure to serve on aliases with regex captures
Date: Thu, 15 Aug 2019 10:36:12 +0000
Message-ID: <66532.rc314256301@nixpkgs.nixlore.dev>
In-Reply-To: <66532.patch.261f85d90b7d@nixpkgs.nixlore.dev>
References: <66532@nixpkgs.nixlore.dev> <66532.patch.261f85d90b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66532#discussion_r314256301
X-GitHub-Login: 7c6f434c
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

In other places you don't do a `NULL` check (and apparently at least `glibc` version of `free` is OK with `free(NULL)`) — why is this place different?
