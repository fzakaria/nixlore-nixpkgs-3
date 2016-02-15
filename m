From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis build fails more often than it doesn't
Date: Mon, 15 Feb 2016 13:17:50 +0000
Message-ID: <6652.c184202152@nixpkgs.nixlore.dev>
In-Reply-To: <6652@nixpkgs.nixlore.dev>
References: <6652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6652#issuecomment-184202152
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did another round of testing. Here are the results for latest 50 PRs:

There are `14` (28%) false negatives we can fix:
- 2 fail due to merge conflicts (still needs investigation why they happen)
- 2 fail due to EOF using curl to download binaries (do we need a feature in Nix to retry?)
- 1 fail due to hydra saying `410 Gone` (do we need to fix Nix to support that?)
- 9 fail due to max log size reached (see #13006)

There are `2` (4%) false negatives that will be hard to fix:
- 2 fail due to job timeout (not much we can do here)

There are `5` (10%) positives:
- 5 actual errors in code
