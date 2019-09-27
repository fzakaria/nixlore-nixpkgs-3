From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Clarissa: init at 1.0-80-g00c2581
Date: Fri, 27 Sep 2019 19:59:09 +0000
Message-ID: <69660.c536077160@nixpkgs.nixlore.dev>
In-Reply-To: <69660@nixpkgs.nixlore.dev>
References: <69660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69660#issuecomment-536077160
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if we want to include tools in nixpkgs that probably just have a single user, since there's a non-zero cost to including new packages, namely maintenance, hydra build time and for NixOS modules it even [slows down everybody's `nixos-rebuild`](https://github.com/NixOS/nixpkgs/issues/57477). See also the discussion in https://discourse.nixos.org/t/we-need-more-defined-guidelines-for-package-inclusion/3592

Maybe [NUR](https://github.com/nix-community/NUR) is a better place to put such packages, or eventually as [Flakes](https://github.com/NixOS/rfcs/pull/49).
