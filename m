From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Sun, 28 May 2017 04:31:58 +0000
Message-ID: <26144.c304492186@nixpkgs.nixlore.dev>
In-Reply-To: <26144@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144#issuecomment-304492186
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I ran `nix-collect-garbage -d`, and now running `nix-build '<nixpkgs>' -p gnuradio -v 4 --pure --cores 8 --no-out-link`~~

~~results in this~~

>scanning for references inside ‘/nix/store/q343nsw48n3abjyx80c8z5gkm74kj048-gnuradio-3.7.11’
>building path(s) ‘/nix/store/06vnp56jbw8w97c24997kmk5mic9xlm7-shell’
>**build input 4 does not exist**
>builder for ‘/nix/store/7cmldwrfp0i6lcbl8zjknvvfasvjap9j-shell.drv’ failed with exit code 1
>error: build of ‘/nix/store/7cmldwrfp0i6lcbl8zjknvvfasvjap9j-shell.drv’ failed`

~~not sure what is causing it since nix-shell works fine~~

edit: it was because i had [-v 4](https://nixos.org/nix/manual/#sec-common-options) for increased verbosity in nix-shell. Oops. I just re-ran it with `nix-shell -p nox --run "nox-review wip --against master^"` and all was well.
