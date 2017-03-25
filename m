From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox fails to start due to Qt being unable to load "xcb" platform plugin
Date: Sat, 25 Mar 2017 12:54:05 +0000
Message-ID: <24315.c289209961@nixpkgs.nixlore.dev>
In-Reply-To: <24315@nixpkgs.nixlore.dev>
References: <24315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24315#issuecomment-289209961
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, @xvapx and @AndersonTorres 

I found a solution to my problem. 

I had a similar problem with libEGL a while back that I couldn't solve even though I updated, rebuilt, rebooted, etc. The problem was that there was a linking mismatch between packages installed by `nix-env` and `systemPackages`. Running `nix-env -u` [solved that problem](https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-245866236).

So, I had a hunch that maybe there is some sort of interference between a `nix-env` installed package using Qt and the virtualbox system package after the last upgrade. So I removed (`nix-env -e $(nix-env -q)`) all `nix-env` packages because I did not use anyone of them. After that starting VirtualBox worked!

However, I had already closed that terminal I ran the command in, so I don't know which packages I had installed :( Sorry for that.
