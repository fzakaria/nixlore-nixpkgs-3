From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI build for libgda-5.2.4 broken
Date: Fri, 18 Aug 2017 18:04:04 +0000
Message-ID: <28371.c323421965@nixpkgs.nixlore.dev>
In-Reply-To: <28371@nixpkgs.nixlore.dev>
References: <28371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28371#issuecomment-323421965
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably an issue in [madjar/nox](https://github.com/madjar/nox). Try running ```nix-shell -p nox --run 'nox-review pr 27743'``` to confirm though (update: it looks like it's failing for an unrelated reason). See madjar/nox#65 for some info on what's happening here. Basically people should start rebasing on nixpkgs-unstable channels instead of master (it won't work in travis though unless you pass --no-merge to nox). Normally it's not a problem because master doesn't have any problems. Check this for libgda status:

https://hydra.nixos.org/build/58895204
