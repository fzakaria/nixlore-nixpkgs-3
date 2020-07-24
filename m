From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/bin/sh` & `/run/current-system/sw/bin/sh` is symlinked to a shell with bash-isms
Date: Fri, 24 Jul 2020 18:47:19 +0000
Message-ID: <74627.c663681182@nixpkgs.nixlore.dev>
In-Reply-To: <74627@nixpkgs.nixlore.dev>
References: <74627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74627#issuecomment-663681182
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this option that lets you replace the `/bin/sh` symlink on your nixos machine

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/shells-environment.nix#L129-L143

But every file that was `#!/bin/sh` or `#!/usr/bin/env sh` etc will still be patched to go to `#!/nix/store/BLAH-bash-BLAH/bin/sh` when installed from nixpkgs

IIRC when I had the option on even `sh` in my `env` still went to the one inside bash's nix store.
So the only thing that would actually use `dash` are scripts you write to point at `#!/bin/sh`, even `#!/usr/bin/env sh` would go to the bash one
