From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Sat, 04 Apr 2020 19:06:58 +0000
Message-ID: <72074.c609075048@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-609075048
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 thanks for the useful tips. I don't have a google account there but I have a server where I can build stuff. How can I see what hydra's eval look like ? is that ok `nix-instantiate ./pkgs/top-level/release.nix --show-trace --option restrict-eval true -I foo=. --arg nixpkgs '{ outPath = ./.; revCount = 0; shortRev = "aabbcc"; }` ?

I would like to push fixes to this branch but in order to not duplicate work, I would like to announce them first and then push (and confirm others look at the list/do the same). 
Once we fix eval, I wonder if it would be fine to just merge and pause "nixos-unstable" for a while as we fix the builds.
