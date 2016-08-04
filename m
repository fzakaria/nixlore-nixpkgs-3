From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: fix #16641 again, undoing part of 07fc652
Date: Thu, 04 Aug 2016 05:34:32 +0000
Message-ID: <17487.c237456913@nixpkgs.nixlore.dev>
In-Reply-To: <17487@nixpkgs.nixlore.dev>
References: <17487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17487#issuecomment-237456913
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I think this is a bigger problem: we want to output Screen and Device sections for each of the drivers; this is also necessary for e.g. the `useGlamor`, `xrandrHeads`, `deviceSection` options to work correctly.  However, while you specify drivers using the `videoDrivers` option, we output sections for the internal `drivers` options.

But the `drivers` option only contains drivers that are mentioned explicitly in `knownVideoDrivers`, see here:
https://github.com/NixOS/nixpkgs/blob/8983df7fb99969248aa82ac659616b75472713d1/nixos/modules/services/x11/xserver.nix#L438-L446

cc @vcunat
