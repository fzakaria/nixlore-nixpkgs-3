From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong Nix expression URL for rxvt_unicode-with-plugins
Date: Fri, 06 Sep 2019 13:09:42 +0000
Message-ID: <68202.c528848209@nixpkgs.nixlore.dev>
In-Reply-To: <68202@nixpkgs.nixlore.dev>
References: <68202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68202#issuecomment-528848209
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a similar situation with mpv-with-scripts
* https://nixos.org/nixos/packages.html?channel=nixos-19.03&query=mpv-with-scripts

It seems that `meta.position` evaluates to `pkgs/build-support/trivial-builders.nix:7`
If I inherit the metadata from `mpv` the position is correct. So I'm think that for expressions that don't have any defined meta data this will happen.
