From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Tue, 16 Oct 2018 12:17:52 +0000
Message-ID: <48337.rc225513477@nixpkgs.nixlore.dev>
In-Reply-To: <48337.rc225500856@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev> <48337.rc225500856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#discussion_r225513477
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

It's undefined behavior. Thanks for the catch!

Yes, it will segfault on both GCC and Clang. Tested with:
```
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define STRING "abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz"

int main() {
        return strncmp(NULL, STRING, strlen(STRING));
}
```
(Sorry for multiple edits, in my previous tries `strncmp` got optimized away).
