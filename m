From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE.md - get more information
Date: Tue, 23 Feb 2016 12:02:43 +0000
Message-ID: <13383.c187672763@nixpkgs.nixlore.dev>
In-Reply-To: <13383@nixpkgs.nixlore.dev>
References: <13383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13383#issuecomment-187672763
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe better than `nix-channel --list` (which doesn't show the actual versions in the channel):
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"15.09.1076.9220f03"
```
I.e. this shows the Nixpkgs version without having to care about the channel configuration etc.
