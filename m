From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] hackagePackages.neuron: Fix build
Date: Fri, 08 May 2020 01:24:18 +0000
Message-ID: <87206.c625578217@nixpkgs.nixlore.dev>
In-Reply-To: <87206@nixpkgs.nixlore.dev>
References: <87206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87206#issuecomment-625578217
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The hackage package is not containing everything needed to actually compile, so pulling the source again from github.

In general, I think packages are considered "broken" if they don't contain all the files that are required to build when uploaded to Hackage.

The easiest thing to do here is to open an issue on the upstream repo (or even better, send a PR) that adds all required files to the `extra-source-files` section in the cabal file.

I think @srid is a big Nix user and Haskeller, so I imagine he will be sympathetic to fixing this.

After this is fixed, let's figure out what to do about 2 and 3.  If @srid doesn't respond in a week or so, let's move forward with this PR and figure out how to fix it here in nixpkgs.  In either case, please feel free to ping me here.
