From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: fix predictable interface names in initrd
Date: Mon, 10 Feb 2020 12:00:17 +0000
Message-ID: <79532.c584089532@nixpkgs.nixlore.dev>
In-Reply-To: <79532@nixpkgs.nixlore.dev>
References: <79532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79532#issuecomment-584089532
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli @worldofpeace I can also split out the change that cleans up the interfaces if that helps to get the rest merged for 20.03. I consider the rest as a bugfix.

The reason to do this is the following: I encountered multiple default routes with different options when the system is fully up, at least with networkd. Therefore I think it would be wise to clean up the networking configuration in stage 1 for stage 2 to ensure no temporary configuration remains.

Edit: This also needs a mention in the release notes which I would of course also write in case we can get a version of this merged.
