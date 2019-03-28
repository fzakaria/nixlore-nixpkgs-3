From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BundlerEnv UTF-8 encoding
Date: Thu, 28 Mar 2019 18:01:41 +0000
Message-ID: <29385.c477708340@nixpkgs.nixlore.dev>
In-Reply-To: <29385@nixpkgs.nixlore.dev>
References: <29385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29385#issuecomment-477708340
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the issue you are running into is in building the dependencies for your shell environment, and in the environment those dependencies are build, only the C and POSIX locales are available so it really doesn't matter what you set `LANG` or `LC_*` to.

You can see this by looking at the output `locale -a` gives in the standard builder environment
```
nix build '(with import <nixpkgs> { }; runCommandCC "locales" { } "locale -a")'
nix-store -l <path of derivation>
```
```
C
POSIX
```
See also https://nixos.org/nix-dev/2017-June/023971.html.
