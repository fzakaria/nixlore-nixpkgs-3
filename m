From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk: search immodules.cache in $NIX_PROFILE
Date: Sat, 16 Apr 2016 08:41:32 +0000
Message-ID: <14568.c210772532@nixpkgs.nixlore.dev>
In-Reply-To: <14568@nixpkgs.nixlore.dev>
References: <14568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14568#issuecomment-210772532
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan Thanks for the label! I updated the description so the issue will be easier to understand for persons that are not following it from #14417 and #14019.

> So this would takes the last $path such that $path/etc/gtk-$version/immodules.cache exists?

Correct. That was unclear so I added the details in the issue description.

> I would wonder if it would make sense to first check a variable along the lines of $GTK3_IM_MODULE_FILE

`$GTK3_IM_MODULE_FILE` was problematic, so it was abandoned in favor of the `NIX_PROFILES`. (details are in the second point of Problems with Nix in the issue description or the previous PR #14417)

> ~/.mutt (master) λ sudo bash -c "echo \$NIX_PROFILES"

Are you using NixOS or Nix only? I find that `NIX_PROFILES` being not set for root quite surprising. My understanding was that `nixos-rebuild` has to be run as root and so it will generate `NIX_PROFILES` for root too, but I might be wrong.
