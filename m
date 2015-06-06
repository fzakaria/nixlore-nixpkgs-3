From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.nix: better error message for non-paths
Date: Sat, 06 Jun 2015 18:30:02 +0000
Message-ID: <6272.c109629760@nixpkgs.nixlore.dev>
In-Reply-To: <6272@nixpkgs.nixlore.dev>
References: <6272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6272#issuecomment-109629760
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say that we shouldn't put arbitrary store paths in `systemPackages`, but with the advent of multiple-output derivations, people might be putting in things like `packageFoo.output5`, which would be a path rather than a derivation (I think?)

Other than that, this looks harmless enough.
