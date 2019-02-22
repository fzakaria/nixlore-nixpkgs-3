From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Demo, RFC] Gentoo-like use-flags
Date: Fri, 22 Feb 2019 17:05:21 +0000
Message-ID: <56110.c466470110@nixpkgs.nixlore.dev>
In-Reply-To: <56110@nixpkgs.nixlore.dev>
References: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110#issuecomment-466470110
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > { pulseaudio ? false }:
> 
> haha @oxij, the crusade against pulseaudio continues :)

I'm not sure this is (entirely) related. I think this instead is to make all "use" flags logically work the same. All `use` are `true` for enabled and `false` for disabled. I don't see proof in the implementation, but I would assume that *in the interest of making this a no-rebuild change* it would default to true *through flags* instead of through tortuous package-dependent logic.

Even, here I'm doubting the "mpv: make an example use-flag" commit is right; the intermediary function has `pulseaudio ? stdenv.isLinux`, which I would rather see as `pulseaudio ? false` and the default use flags have `pulseaudio = stdenv.isLinux` or similar. Am I misinterpreting something in the demo?
