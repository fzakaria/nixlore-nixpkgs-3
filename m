From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Thu, 19 Dec 2019 04:42:45 +0000
Message-ID: <14671.c567329947@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-567329947
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a `overrideModAttrs` in the `buildGoPackage` function. However I can't seem to access that in the resulting derivation. As in `pkgs.caddy.override` cannot access `overrideModAttrs` and neither can `pkgs.caddy.overrideAttrs`.

Instead it seems like it is needed to override the `go-modules` derivation located in `pkgs.caddy.go-modules`.

No documentation on how to override the `go-modules` derivation to add an extra go package into the go-modules.
