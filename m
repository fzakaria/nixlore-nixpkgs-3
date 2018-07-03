From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] programs/nix-index.nix: init module
Date: Tue, 03 Jul 2018 16:05:44 +0000
Message-ID: <40679.c402209604@nixpkgs.nixlore.dev>
In-Reply-To: <40679@nixpkgs.nixlore.dev>
References: <40679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40679#issuecomment-402209604
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would make more sense to create a package from this, so you can do (import <nixpkgs> {}).nix-locate-cached. Completion scripts can be installed in the shells respective path in $out. This would also allow non-NixOS users to use this.

I'm not sure if that would work easily. This cannot be built in Hydra because it requires network access. A module makes the most sense to me until we can convince everyone that this should be shipped automatically in the channels in place of programs.sqlite. You only want to run nix-index when ```pkgs.path``` is changed.
