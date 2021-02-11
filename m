From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Thu, 11 Feb 2021 17:51:55 +0000
Message-ID: <87903.c777675502@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-777675502
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion I have worked a bit more on https://github.com/alexarice/all-agda so that more stuff is now read from json files. If you look in the various `versions.json` files, you will see that the necessary things are:

- version name
- sha256
- list of agda versions that the library works with
- list of dependencies including their version

I believe if the package-index was extended to contain this data (in particular I don't believe it currently contains the last 2) then it could be used. I'd also be willing to help upstream some of this data if this is the direction that is chosen
