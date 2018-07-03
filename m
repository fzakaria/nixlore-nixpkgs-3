From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Tue, 03 Jul 2018 20:14:00 +0000
Message-ID: <42932.c402279060@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402279060
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`CLICOLOR_FORCE` is not specific to `cmake` and is meant to affect other programs too, so if we export it we should do this globally (in the stdenv). However, both ways will be visible in nix-shell, which may be as undesirable as hardening was before #28029.

> Note that simply running `CLICOLOR_FORCE=1 cmake ...` won't do it, we need to actually export it, so subprocesses can see it.

`export var=val; program` and `var=val program` have exactly the same effect on the program. The only difference is that `export` also sets the variable for the current shell and for future programs.
