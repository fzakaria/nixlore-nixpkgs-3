From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Fri, 05 Feb 2021 16:19:31 +0000
Message-ID: <87903.c774133532@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-774133532
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I can't exactly remember why I stopped trying to use the index but I spent a good half a day trying to get it to work before deciding to roll up my own thing.

I believe the main problem was the mapping between agda versions and package versions. Once this had to be manually specified, I had to manually do something each package anyway, and by that point typing in the (very low amount of) hashes was was far easier than trying to get the package index's data in the correct format.

Secondly, part of the reason for making my own repository was so that I could mess around with stuff without worrying whether it was the correct fit for nixpkgs and so that I could push whatever I wanted and pin whatever versions or commits of packages make sense (my main motivation was to get a development version of agda with a development version of cubical). Doing this and then tying myself to package-index seemed contradictory.

Hope this helps. If you are determined to use the package-index, my personal thought on the easiest way to do it is to add functionality to agda-pkg which prints out data in the exact format you want. This will almost certainly be easier than trying to work out where this data currently is in agda-pkg and trying to parse it.
