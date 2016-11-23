From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to get latest grsecurity kernel on nixos-stable
Date: Wed, 23 Nov 2016 05:19:13 +0000
Message-ID: <20640.c262436540@nixpkgs.nixlore.dev>
In-Reply-To: <20640@nixpkgs.nixlore.dev>
References: <20640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20640#issuecomment-262436540
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) The language that suggests that it's possible to use a custom kernel with the module has been removed from the manual. I'm still undecided on how to deal with the issue more comprehensively. The problem is basically how to support some amount of customization while ruling out invalid configurations.

2) If you really want this, I suggest working from the definition of `linux_grsec_nixos` in `top-level/all-packages.nix`. You can copy-paste and tweak as necessary.
I don't recommend doing this, because you risk having to deal with boot failures &c that would otherwise be caught by our automated testing. Instead, consider waiting for the channel. If it lags, you can always cherry-pick version bumps from `nixos-unstable`.

EDIT: some minor corrections
