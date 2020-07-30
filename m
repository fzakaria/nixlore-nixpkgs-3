From: "egasimus" <egasimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `arcan` and `durden`
Date: Thu, 30 Jul 2020 19:11:29 +0000
Message-ID: <49626.c666611537@nixpkgs.nixlore.dev>
In-Reply-To: <49626@nixpkgs.nixlore.dev>
References: <49626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49626#issuecomment-666611537
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gazally thanks, that worked!

I brushed the dust off my Arcan/Nix code just to try out your suggestion. Now I have Arcan, its core utilities and the example compositors (except `safespaces` which fails to find something or other) running on my system, including a terminal - one more thing to run besides `startx`, `sway`, or `fbterm` in a vanilla console! Neat!

I skipped the whole overlays thing and ended up with a file that can be submitted to Nixpkgs (or imported into `environment.systemPackages=[(pkgs.callPackage (import ./Arcan.nix) {})]`). Guess I should share that part of my config as a gist or something before submitting a PR?

Or is there something missing, as might be suggested by https://gist.github.com/telent/4a92294a767656759959006fe8440122?

Food for thought a.k.a. *"and then what?"*:
* Port my i3 keys to a fork of Durden, ripping some features from Prio to finally organize my daily terminal->browser->devtools grind in a sane way :grin: 
* We have a powerful engine on our hands and a whole lot of Lua ricing to do. Would be cool if some logic from `awesomewm` can be ported over to an environment outside X.
