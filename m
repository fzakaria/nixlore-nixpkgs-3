From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: 2.6.1 -> 2.8.0
Date: Sun, 23 Dec 2018 21:22:50 +0000
Message-ID: <52738.rc243776200@nixpkgs.nixlore.dev>
In-Reply-To: <52738.rc243776182@nixpkgs.nixlore.dev>
References: <52738@nixpkgs.nixlore.dev> <52738.rc243776182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52738#discussion_r243776200
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmlint/blkid-hack.patch b/pkgs/tools/misc/rmlint/blkid-hack.patch
> @@ -0,0 +1,18 @@
> [...]
> +--- a/lib/utilities.c
> ++++ b/lib/utilities.c
> +@@ -76,7 +76,7 @@
> + #endif
> +
> + #if HAVE_BLKID
> +-#include <blkid/blkid.h>
> ++#include <blkid.h>

```console
$ echo $NIX_CFLAGS_COMPILE
 -isystem /nix/store/kxv2wp4yyp2qy04kjyq5j6jqpc02chn0-bash-interactive-4.4-p23-dev/include -isystem /nix/store/a5c1dp77hfyk6975r0bjjxbijmgvxyb8-util-linux-2.33-dev/include -isystem /nix/store/kxv2wp4yyp2qy04kjyq5j6jqpc02chn0-bash-interactive-4.4-p23-dev/include -isystem /nix/store/a5c1dp77hfyk6975r0bjjxbijmgvxyb8-util-linux-2.33-dev/include
```
