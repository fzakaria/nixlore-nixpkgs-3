From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avrgcc: rename to avrgcc-unwrapped; add wrappers
Date: Fri, 12 Oct 2018 18:55:41 +0000
Message-ID: <48278.c429425918@nixpkgs.nixlore.dev>
In-Reply-To: <48278@nixpkgs.nixlore.dev>
References: <48278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48278#issuecomment-429425918
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: from me on this. We want everyone to use the cc-wrapper for cross compilation. It should be possible to do something like:
```
nix-build '<nixpkgs>' -A hello --arg crossSystem '{ config = "avr"; }'
```
That way we can cross compile the entire Nixpkgs.
