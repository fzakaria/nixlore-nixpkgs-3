From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Mon, 06 May 2019 23:48:12 +0000
Message-ID: <21403.c489827356@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-489827356
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden: Okay, after giving this a try in rebasing, I found out that a lot has changed for blivet and related packages, so doing the rebase properly needs a lot more time to do, which I currently do not have :-/

So from the packages that were added here which are not yet part of nixpkgs, only `mpathconf` and `pocketlint` are missing, so adding them in separate pull requests would probably be a good idea.

Also, speaking of separating these things, I also made VM tests of `blivet` and `libblockdev` (which in turn need a few package changes), which would also make sense to do in separate pull requests as well.

Particularly if we could get `nixos/tests/blivet.nix` separated (and also updated to version 3.1.3) from this pull request and possibly merged, this would already by a huge step and would help a lot in bringing `nixpart` forward. If someone has time to work on the latter, that would be great :-)
