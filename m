From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GC Warning: Bad initial heap size 100000 - ignoring it.
Date: Fri, 12 Oct 2018 18:35:06 +0000
Message-ID: <43339.c429419594@nixpkgs.nixlore.dev>
In-Reply-To: <43339@nixpkgs.nixlore.dev>
References: <43339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43339#issuecomment-429419594
X-GitHub-Login: pukkamustard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same warning running on a Rasberry Pi 3 (aarch64).

Warning is coming from `libgc` (https://github.com/ivmai/bdwgc/blob/c50de12ab045b57953e152545836c23f76e7bc24/misc.c#L1289) and seems to be caused by this option: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/installation-device.nix#L66
