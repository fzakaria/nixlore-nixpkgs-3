From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-shell as shebang for ghcWithPackages
Date: Mon, 07 Dec 2015 00:04:42 +0000
Message-ID: <11514.c162377842@nixpkgs.nixlore.dev>
In-Reply-To: <11514@nixpkgs.nixlore.dev>
References: <11514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11514#issuecomment-162377842
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this is a bug in Nix. You can see that nix-build just does a split on spaces, so you can't supply any parameters which need to be quoted:

https://github.com/NixOS/nix/blob/master/scripts/nix-build.in#L59
