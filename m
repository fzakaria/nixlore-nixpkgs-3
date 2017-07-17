From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider changing `nixpkgs-overlays` to a list of paths
Date: Mon, 17 Jul 2017 00:36:25 +0000
Message-ID: <27065.c315649570@nixpkgs.nixlore.dev>
In-Reply-To: <27065@nixpkgs.nixlore.dev>
References: <27065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27065#issuecomment-315649570
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Channels are generally supposed to be entire package sets. `<nixpkgs-overlays>` is a special case, handled here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/impure.nix#L43

If you want multiple overlay-channels applied to multiple package sets, you need to inject them as the `overlays` attr passed to the nixpkgs top-level function, either locally (as in my first comment), or remotely, by having a separate repo or subpath in a repo for each combination of overlays, e.g. "<my-overlays/base/+overlay1/+overlay2>". At cursory glance, all autoUpdate does is run `nix-channel --update <named-channel>; nixos-rebuild switch` every interval. If you need composability, you will need to augment that nixos module or simply write your own cronjob that will do the local injection of overlays.

If you want multiple overlays applied to a *single* channel, this gets simpler: just set the `<nixos>` channel appropriately, then list the overlays you want as `nixpkgs.overlays = [ (import <overlay1>) (import <overlay2>) ];`.

Taking a step back from all this messy config, if all you're trying to do is curate working sets of packages for novices to use, I suggest just avoiding all the client-side complexity that overlays introduce and making a different branch of nixpkgs for each user-type, then simply setting something like `nix-channel --add https://github.com/knedlsepp/nixpkgs/archive/${branchName}.tar.gz nixos` and using `autoUpgrade`(or cronned `nix-channel --update`, at least). This way, the package set you're trying to express locally using overlays is instead a single remote branch on github composed of multiple merged topic branches.
