From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoinarmory segfaults in nixos-unstable
Date: Sat, 30 Sep 2017 19:35:12 +0000
Message-ID: <29956.c333330968@nixpkgs.nixlore.dev>
In-Reply-To: <29956@nixpkgs.nixlore.dev>
References: <29956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29956#issuecomment-333330968
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream build process in still quite messy, with embedded libraries concretely integrated into build files. I've got a modified nix expression that replaces some of the deps with libs in the store, but with both variants I still get either a SegFault in ArmoryDB or a SIGILL in _CppBlockUtils.so. I don't know if I can invest much more time in fixing this. I suspect the issues originate upstream, FWIW.

Personally, I'm running a gcrooted-closure that I've kept unchanged for some months now.
