From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Sun, 05 Jul 2020 14:49:53 +0000
Message-ID: <83104.c653898125@nixpkgs.nixlore.dev>
In-Reply-To: <83104@nixpkgs.nixlore.dev>
References: <83104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83104#issuecomment-653898125
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this to incorporate all feedback (and rebased on master).

I think we actually ended up compatible with (sane usage of) the previous definitions, at least the config implementation looks identical modulo handling of defaults to me, and the example from the previous documentation produces identical results.

There is a slight potential for errors in configs that used sloppy types before, e.g. a string value for `maxJobs` will lead to an error like this:
> error: The option value 'nix.buildMachines.[definition 1-entry 1].maxJobs' in ... is not of type 'signed integer'.
I added an item to the release notes about that.
