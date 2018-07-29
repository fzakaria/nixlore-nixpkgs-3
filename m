From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation: install all outputs
Date: Sun, 29 Jul 2018 16:49:17 +0000
Message-ID: <44168.c408690252@nixpkgs.nixlore.dev>
In-Reply-To: <44168@nixpkgs.nixlore.dev>
References: <44168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44168#issuecomment-408690252
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For development nearly nothing currently supports that since setup hooks won't be run. And most likely isn't going to be fixed without a major redesign.

This doesn't just apply to headers & libraries. Things like man pages are now frequently missing when someone decides to add a separate output for it. Not everyone is installing their packages through ```systemPackages```. I think it's a bad idea to expect everyone to be doing this, especially when it only is possible when you have root privileges, or have set up something else like home-manager.

I have added a commit to restore the buildEnv behavior. I agree that it makes sense to only use one output in buildEnv's case because it can be configured to add more outputs by the user. ```nix-env``` provides no equivalent configuration, however.
