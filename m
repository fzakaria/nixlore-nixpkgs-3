From: "aptlin" <aptlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gensim: added Gensim 2.1.0 and related tools
Date: Mon, 15 May 2017 15:30:56 +0000
Message-ID: <25804.rc116523278@nixpkgs.nixlore.dev>
In-Reply-To: <25804.rc116512680@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev> <25804.rc116512680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804#discussion_r116523278
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -31346,6 +31346,17 @@ EOF
> [...]
> +
> +  pyro4 = callPackage ../development/python-modules/pyro4.nix { };
> +
> +  pyemd = callPackage ../development/python-modules/pyemd.nix { };
> +
> +  morfessor = callPackage ../development/python-modules/morfessor.nix { };
> +
> +  gensim = callPackage ../development/python-modules/gensim.nix { };

What is the point, @FRidh, if they are all related to one package -- gensim? Spreading them over the entire file would only increase the entropy, it seems.
