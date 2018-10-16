From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Tue, 16 Oct 2018 13:05:10 +0000
Message-ID: <48337.rc225529507@nixpkgs.nixlore.dev>
In-Reply-To: <48337.rc225500856@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev> <48337.rc225500856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#discussion_r225529507
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/nix-etag-1.15.4.patch b/pkgs/servers/http/nginx/nix-etag-1.15.4.patch
> @@ -0,0 +1,87 @@
> [...]
> +-        return NGX_ERROR;
> +-    }
> ++    real = ngx_realpath(clcf->root.data, NULL);
> ++
> ++    #define NIX_STORE_DIR "/nix/store"
> ++    #define NIX_STORE_LEN ngx_strlen(NIX_STORE_DIR)
> ++
> ++    if (!ngx_strncmp(real, NIX_STORE_DIR, NIX_STORE_LEN)

Right, I've edited the post above as soon as I've noticed :-) Also, fixed in 971f8e2c779f57a3dfc931161d266b2c32b1d67e.
