From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver: assert that either desktop- or window manager is not "none"
Date: Sat, 04 Nov 2017 15:31:53 +0000
Message-ID: <30517.c341905987@nixpkgs.nixlore.dev>
In-Reply-To: <30517@nixpkgs.nixlore.dev>
References: <30517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30517#issuecomment-341905987
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, I am quite unhappy with this (since my rebuild just broke)
If I enable only a single windowmanager (i.e. xmonad), why would I need to explicitly define `default = "xmonad"`?

Some sort of default should be figured out automatically. 
Can we give the modules something like `default = mkDefault "xmonad";` ?
