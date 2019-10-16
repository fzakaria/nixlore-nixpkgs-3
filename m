From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for libgda on darwin
Date: Wed, 16 Oct 2019 16:41:48 +0000
Message-ID: <71200.c542789781@nixpkgs.nixlore.dev>
In-Reply-To: <71200@nixpkgs.nixlore.dev>
References: <71200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71200#issuecomment-542789781
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for contributing @lavoiesl :cherry_blossom: 

> I’m not entirely sure what it required from the checklist template.
> I couldn't run nix-shell -p nix-review --run "nix-review wip" and I didn't figure out how to run nix path-info -S

None of the things are required to submit a PR, it's mostly a checklist of info for the reviewers.
Only minimum thing for things to be considered is if they fit https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md. It's encouraged to check whatever you believe you've done or is valid.

As for `nix path-info -S`, you should give it the result symlink for what was built
```
nix path-info -S ./result
```
and it's only really useful info if you maybe added a dependency. And in this case I would have been interested in checking that changes for darwin don't have effects on linux.
As you've built it on darwin, I don't think you could've produced that info.
