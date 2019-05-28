From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: get perl in HOST_PATH for patch-shebangs
Date: Tue, 28 May 2019 18:20:17 +0000
Message-ID: <61631.c496631508@nixpkgs.nixlore.dev>
In-Reply-To: <61631@nixpkgs.nixlore.dev>
References: <61631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61631#issuecomment-496631508
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can this go in?
> 
> Perhaps just
> [75420af](https://github.com/NixOS/nixpkgs/commit/75420af583ca611bbe012cb78ec233489156e6f4)
> 
> to avoid mass-rebuild and possible affecting 1000+ of perlPackages
> The rest of derivations (`ddclient`, `po4a`) are already fixed, so `biber` seems to be the only one which need `hostPlatform`'s `perl`

Anything that installs a perl script that needs to be executed will need the host platform's perl. That should be a lot of scripts that it isn't worth patching these manually. We should revert those fixes.
