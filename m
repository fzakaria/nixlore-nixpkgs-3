From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Sat, 27 Oct 2018 23:52:56 +0000
Message-ID: <47684.c433664739@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#issuecomment-433664739
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documenting this limitation (which is *still* the case, not only for `config` but because just appending overlays won't suddenly make things more deterministic as the existing overlays are still in effect) will not suddenly prevent people from using this and once that lands in nixpkgs, people probably *will* build things around this, so I think we have to be really careful whether we really want something like this.

What would be the actual use cases where importing `<nixpkgs/nixos/tests/make-test.nix>` or `<nixpkgs/nixos/lib/testing.nix>` wouldn't work?
