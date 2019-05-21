From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [19.03] firefox 66.0.5 -> 67.0, firefox-bin: 66.0.5 -> 67.0, firefox-esr-60: 60.6.3esr -> 60.7.0esr
Date: Tue, 21 May 2019 16:46:47 +0000
Message-ID: <61765.c494469805@nixpkgs.nixlore.dev>
In-Reply-To: <61765@nixpkgs.nixlore.dev>
References: <61765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61765#issuecomment-494469805
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My experience with nix-review and rebuilds of this size isn't very positive. It works for a few packages but if ~20k packages are being touched it easily doesn't help you come to a good conclusion. `nix-review` (used to?) stop(s) at the first failure. There are a lot of broken packages in nixpkgs… :/

I started a `release.nix` build on my hydra yesterday: https://hydra.h4ck.space/eval/186 (ipv6 only). While it does only run the NixOS tests those give a nice overview of the state of breakage. There might be some breakage but we will only notice that if we try building all the things. Which the NixOS hydra (https://hydra.nixos.org/jobset/nixpkgs/staging-19.03) does right now.
