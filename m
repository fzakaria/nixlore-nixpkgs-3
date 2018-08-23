From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Thu, 23 Aug 2018 23:34:31 +0000
Message-ID: <45432.c415605780@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-415605780
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I didn't realize the fixed part of fixedOutput.  Personally I think the improvement in simplicity and transparency is worth rebuilds -- particularly since the upstream hashes are moving and a re-hash internally makes it very hard to figure out how to get the src after the fact -- but admittedly I don't have much knowledge about Hydra space/time limitations and costs.

For users who aren't using Hydra and are rebuilding everything from source, it's quite nice to have hashes that match upstream's hashes, because if one is missing they can go hunting for the missing src package in a relatively straightforward way.  

That said, I'm ok with whichever approach other maintainers would like to take.
