From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoPackage: move `goDeps` from `JSON` to `nix`
Date: Mon, 25 Jul 2016 17:09:14 +0000
Message-ID: <17254.c235017426@nixpkgs.nixlore.dev>
In-Reply-To: <17254@nixpkgs.nixlore.dev>
References: <17254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-235017426
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am down with the goals of this change.  By having go-binaries reference their dependencies + versions it will assist with keeping go-binaries working.  I feel that this change calls into question the purpose of `pkgs/development/go-modules/libs.json`.  From now on the only purpose of that file is for go development environments.  I would argue that most dev environments would have a particular set of versions they care about that shouldn't change just because the user updates nixpkgs.  My preference is to remove that file and force people to handle dependencies themselves.

Are there any docs that should be updated with this change?  Specifically docs which reference go2nix and/or how to write a go-binary package.

Also - question for @kamilchm - Are the versions of go dependencies the same as those in `pkgs/development/go-modules/libs.json` or are they the current revision of master from the source repo?  IMO they should be the same as `libs.json` so this change doesn't introduce any weird bugs.
