From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Mon, 18 Jan 2016 02:15:26 +0000
Message-ID: <12339.c172408498@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-172408498
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had some time today to try this out. Definitely seems like a step in the right direction. I don't have the Nix language prowess to do this myself, yet, for sure.

Regarding the new symlinking approach that these changes take, I'd like to discuss with you what I see as two alternatives.

First, [you mentioned that it might be possible to get rid of the symlinks and/or copied filesin the home directory altogether](https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-171020200). Do you think it would be worth it to do that? Personally, after realizing the `save` directory is located there, and that installing themes and dfhack is much easier with the symlinked/copied files, I don't think so, but I'd like to hear your opinion.

Second, the difference between the current approach, before this pull request, and the approach this pull request takes, is that this pull request has more symbolic links in the data directory rather than copied directories. I am having trouble thinking how to install a theme with this new approach.

I mean, it seems to me like, when creating a package for a theme, we could link to the raw, data/art, data/config and such directories of the theme, but how do we get the dwarf-fortress script to link to the theme's versions of these directories rather than the vanilla versions?

The approach I took in #11301 was to install the theme files over the top of the original files in the install phase, but I don't think that meshes with this new approach, either.
