From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly search for latest successful hydra build snapshot for a package?
Date: Wed, 30 Jan 2019 13:29:42 +0000
Message-ID: <54924.c458943563@nixpkgs.nixlore.dev>
In-Reply-To: <54924@nixpkgs.nixlore.dev>
References: <54924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54924#issuecomment-458943563
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I want to use the latest success build of a package, how should I do a search for it?

Builds from master can be found in [trunk](https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-jobs)

> I can't find any documentation on this issue, is there any that I miss?

Not that I know of unfortunately.

> Is there any tool that do the search like this but for shell.nix instead of a single package (searching for latest snapshot which able to build the entire expression build dependencies )?

Probably not. There's a list of git revisions that are backed by the hydra cache here: https://channels.nix.gsc.io/nixpkgs-unstable/history-v2 (the latest at the bottom I think)
So going through those until successful is an option. Should be possible to make a script out of the pieces.
