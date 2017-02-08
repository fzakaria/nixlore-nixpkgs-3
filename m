From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Wed, 08 Feb 2017 01:58:35 +0000
Message-ID: <14680.c278206022@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-278206022
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did these additional things:

* `groupadd --system nixbld`
* Add `nixos-install` and `nix-instantiate` to `PATH`
* `git clone --depth 1 https://github.com/NixOS/nxpkgs-channels.git -b nixos-16.09`
* `export NIX_PATH=nixpkgs=$HOME/nixpkgs-channels`

Now nixos-install fails with:

    error: the build users group 'nixbld' has no members
