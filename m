From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 01:24:59 +0000
Message-ID: <56227.c466724050@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466724050
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of this stuff looks good, but I disagree with the high level goal of adding use-flags. While I previously thought it was a good goal for Nixpkgs to have, I now think it would make the end user experience worse. The two main reasons are:

1. Any non-trivial USE flags are going to cause mass rebuilds. Unlike Gentoo, very few users expect to have to rebuild everything from source. It also leads to fragmentation, where we now need to know what USE flags you have set when you report that something is broken. We have a hard enough time getting things to work correctly in vanilla Nixpkgs without having to worry about every permutation of Nixpkgs a user might have (this of course applies to overlays too, but i think there is less of an expectation that an overlay will work). For this same reason, I think we should start discouraging config flags like ```config.pulseaudio``` or ```config.cudaSupport``` as they are almost guaranteed to be broken without having a whole new jobset on Hydra.

2. You can accomplish the exact same thing as USE flags with your own overlay. As long as you know which packages you are using, you just have to do an override for each package with the flag. This is both more specific and more flexible than Gentoo's USE flags. There are definitely some improvements possible for this like standardizing the naming of the arguments (as seen in many extra args here). I think we should encourage overlays instead of trying to port the USE system over to Nixpkgs. If someone wants to start maintaining these, that would be very useful for the community, but they should be separate from Nixpkgs.

These are mainly pragmatic reasons and I definitely set the allure of USE flags. I just think the same thing could be accomplished with overlays, with much more specificity, and less mass rebuilds.
