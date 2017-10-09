From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: added new patch data-dirs-from-nix-profiles.patch
Date: Mon, 09 Oct 2017 17:56:07 +0000
Message-ID: <30234.c335235482@nixpkgs.nixlore.dev>
In-Reply-To: <30234@nixpkgs.nixlore.dev>
References: <30234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30234#issuecomment-335235482
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michalrus I have tested it with `evolution` from 17.03, not from this branch.

I have tried build `gedit` from this branch (it is faster). I have 'aspellDicts.cs' and 'aspellDicts.en' in 'systemPackages' and installed another dict via `nix-env -iA nixos.aspellDicts.de` and all of them where available (prefs -> tools -> set language).

And about `nixpkgs/nixos/modules/programs/environment.nix`, I am just not sure, if removing that code should be part of this PR. I think it is useless even with current `aspell` derivation and cloud be removed  regardless whether this PR gets accepted or not.
