From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Sat, 05 Jan 2019 09:57:15 +0000
Message-ID: <48337.rc245473066@nixpkgs.nixlore.dev>
In-Reply-To: <48337.patch.1f24685d93e9@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev> <48337.patch.1f24685d93e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#discussion_r245473066
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/nix-etag-1.15.4.patch b/pkgs/servers/http/nginx/nix-etag-1.15.4.patch
> @@ -0,0 +1,90 @@
> [...]
> +     }
> +
> +-    etag->value.len = ngx_sprintf(etag->value.data, "\"%xT-%xO\"",
> +-                                  r->headers_out.last_modified_time,
> +-                                  r->headers_out.content_length_n)
> +-                      - etag->value.data;
> ++    #define NIX_STORE_DIR "/nix/store"
> ++    #define NIX_STORE_LEN ngx_strlen(NIX_STORE_DIR)

Maybe this could be determined during configure phase along with the length by looking up the `NIX_STORE` environment variable.
