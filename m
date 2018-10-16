From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Tue, 16 Oct 2018 12:13:10 +0000
Message-ID: <48337.rc225511872@nixpkgs.nixlore.dev>
In-Reply-To: <48337.rc225501325@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev> <48337.rc225501325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#discussion_r225511872
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/nix-etag-1.15.4.patch b/pkgs/servers/http/nginx/nix-etag-1.15.4.patch
> @@ -0,0 +1,87 @@
> [...]
> ++    if (!ngx_strncmp(real, NIX_STORE_DIR, NIX_STORE_LEN)
> ++        && real[NIX_STORE_LEN] == '/'
> ++        && real[NIX_STORE_LEN + 1] != '\0')
> ++    {
> ++         ptr1 = real + NIX_STORE_LEN;
> ++        *ptr1 = '"';
> ++
> ++        ptr2 = (u_char *) ngx_strchr(ptr1, '-');

In that case, it doesn't match. See `&& real[NIX_STORE_LEN] == '/'` in condition above.
