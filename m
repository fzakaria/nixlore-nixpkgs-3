From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird doesn't start with grsecurity enabled
Date: Fri, 14 Oct 2016 12:03:17 +0000
Message-ID: <19403.c253781676@nixpkgs.nixlore.dev>
In-Reply-To: <19403@nixpkgs.nixlore.dev>
References: <19403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19403#issuecomment-253781676
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. Thank you for testing.

Whether hardening is enabled during the build shouldn't matter here.

The `paxctl` output you showed suggests the marking didn't "take" for some reason, how vexing ... Forcibly setting `m` on the thunderbird binary does work (this is how I tested it, building thunderbird is infeasible for me). 

All I can think of right now is that `paxctl` and `patchelf` may be interacting badly, so `paxctl` might need to run after the fixup phase.
