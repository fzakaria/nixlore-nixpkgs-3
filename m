From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unexpected EOF reading a line (new incarnation of old bug)
Date: Mon, 09 Jul 2018 15:43:16 +0000
Message-ID: <43255.c403524347@nixpkgs.nixlore.dev>
In-Reply-To: <43255@nixpkgs.nixlore.dev>
References: <43255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43255#issuecomment-403524347
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue you linked looks like it's unrelated to that. Can you please retry by running the following:
```sh-session
$ nix-build -E '(import <nixpkgs> {}).pkgsi686Linux.libdvdread_4_9_9.overrideAttrs (drv: { preFixup = (drv.preFixup or "") + "set -x"; })'
```
This should print out what is executed in the shell.
