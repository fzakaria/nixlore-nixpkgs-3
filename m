From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal builder: clean dist and other special files
Date: Mon, 07 Jul 2014 09:50:15 +0000
Message-ID: <3113.c48159505@nixpkgs.nixlore.dev>
In-Reply-To: <3113@nixpkgs.nixlore.dev>
References: <3113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3113#issuecomment-48159505
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer the cabal builder used for Nix builds to be as simple as possible, and then there could be "derived versions" that add more intelligence by overriding the default `preConfigure` or `preBuild` hooks. I haven't had time to work out a concrete proposal yet, unfortunately; I would be nice to be able to make more specific suggestions. I just feel like `nix-shell` is a separate use-case on top of `nix-build`, and I would like the code to reflect that layering, i.e. intelligence that nix-build doesn't need shouldn't be in the code run by nix-build.
