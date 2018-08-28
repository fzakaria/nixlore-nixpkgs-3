From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix range assertions on 32 bit Nix
Date: Tue, 28 Aug 2018 23:22:56 +0000
Message-ID: <45722.c416772020@nixpkgs.nixlore.dev>
In-Reply-To: <45722@nixpkgs.nixlore.dev>
References: <45722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45722#issuecomment-416772020
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added checks that the value is >= 0. I also kept the `isInt` assertions, since the value should be an integer. There are a number of `assertRange` checks that should probably have an int check as well, but currently do not.

Also, if NixOS/nix#2378 is merged, this PR would no longer be necessary.
