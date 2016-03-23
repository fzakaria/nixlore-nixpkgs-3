From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager: uses hardcoded path to ping
Date: Wed, 23 Mar 2016 13:15:29 +0000
Message-ID: <14103.c200339989@nixpkgs.nixlore.dev>
In-Reply-To: <14103@nixpkgs.nixlore.dev>
References: <14103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14103#issuecomment-200339989
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm, I didn't consider NixOS vs Nix on other platforms. That makes sense. I think @abbradar makes a good point about the use of nm on !NixOS, and we can basically choose between these:
1. keep network-manager partially broken on NixOS due to the hardcoded path
2. break nm partially on !NixOS with the changed path

My guess is that this change would unbreak more setups than it would break.

And btw, the mentioned change does work now that I've had the chance to try it out. Opened #14155
