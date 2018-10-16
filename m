From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Tue, 16 Oct 2018 12:31:20 +0000
Message-ID: <48337.rc225517454@nixpkgs.nixlore.dev>
In-Reply-To: <48337.rc225500856@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev> <48337.rc225500856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#discussion_r225517454
X-GitHub-Login: gebner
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

Oh, it segfaults very well.  It just doesn't happen in your example since `strncmp` is a pure function.  The compiler then [optimizes it away](https://godbolt.org/z/oBa3bT) because the result is not used.
```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define STRING "abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz"

int main() {
  // segfault
  printf("%i\n", strncmp(NULL, STRING, strlen(STRING)));
}
```
