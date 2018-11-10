From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Renames stateVersion to stateEpoch
Date: Sat, 10 Nov 2018 03:30:38 +0000
Message-ID: <50112.c437554931@nixpkgs.nixlore.dev>
In-Reply-To: <50112@nixpkgs.nixlore.dev>
References: <50112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50112#issuecomment-437554931
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[From IRC](https://logs.nix.samueldr.com/nixos-dev/2018-11-10#1541820328-1541820433;):

> [22:25:28] &lt;ekleog> potential issue: release notes were done for releases, now the “manual steps for upgrading” needs to be done in a stateEpoch log which needs to be somewhere
> [22:25:42] &lt;samueldr> ekleog: right!
> [22:26:01] &lt;samueldr> but thos possibly can be coupled with the release notes
> [22:27:13] &lt;samueldr> describing that for 101, foo's stateful directory will move from /dev/null to /dev/urandom, and for 102 bar's configuration file needs to be written in COBOL

So yeah, good point there, this makes it a tad harder to describe the changes in the release notes. Though, while the number itself is uncoupled from the releases, the notes about incompatible changes could realistically still be described in the release notes.

Though, since not *all* changes requiring an increase in `stateEpoch` requires to increment it, it's entirely possible  that during a single release only one epoch is going to be used. Even possible through two releases, while the following could have three, or more!
