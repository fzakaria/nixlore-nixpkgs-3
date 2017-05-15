From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nvidia] : 404 error while installing nvidia driver
Date: Mon, 15 May 2017 08:04:45 +0000
Message-ID: <25721.c301404944@nixpkgs.nixlore.dev>
In-Reply-To: <25721@nixpkgs.nixlore.dev>
References: <25721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25721#issuecomment-301404944
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env` and `nix-build` have it

    $ nix-build --help | grep "\-I "
                     [-k] [--keep-failed] [-K] [--fallback] [--readonly-mode] [--log-type type] [--show-trace] [-I path] [--option name value]
           -I path
               Paths added through -I take precedence over NIX_PATH.
               The search path can be extended using the -I option, which takes precedence over NIX_PATH.

    $ nix-env --help | grep "\-I "
                   [--keep-failed] [-K] [--fallback] [--readonly-mode] [--log-type type] [--show-trace] [-I path] [--option name value]
           -I path
               Paths added through -I take precedence over NIX_PATH.
               The search path can be extended using the -I option, which takes precedence over NIX_PATH.

    $ nixos-rebuild --help | grep "\-I "
                   $ nixos-rebuild switch -p test -I nixos-config=./test.nix
