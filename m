From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Sat, 28 Mar 2020 22:05:04 +0000
Message-ID: <83111.rc399715041@nixpkgs.nixlore.dev>
In-Reply-To: <83111.rc399712579@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev> <83111.rc399712579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#discussion_r399715041
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/h2o/nix-store-etag.patch b/pkgs/servers/http/h2o/nix-store-etag.patch
> @@ -0,0 +1,63 @@
> [...]
> ++++ b/include/h2o/filecache.h
> +@@ -29,7 +29,8 @@
> + #include "h2o/memory.h"
> + #include "h2o/time_.h"
> +
> +-#define H2O_FILECACHE_ETAG_MAXLEN (sizeof("\"deadbeef-deadbeefdeadbeef\"") - 1)
> ++/* + 2 to account for the surrounding quotes */
> ++#define H2O_FILECACHE_ETAG_MAXLEN (@nixStoreHashLen@ + 2)

It's the maximum length, not the buffer size, [which has 1 added to it](https://github.com/h2o/h2o/blob/b4775b5320ad5061761bd72d5a8092d49e2e4f93/include/h2o/filecache.h#L47):

```c
            struct {
                char buf[H2O_FILECACHE_ETAG_MAXLEN + 1];
                size_t len;
            } _etag;
```
