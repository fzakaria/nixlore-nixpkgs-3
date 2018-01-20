From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails: No space left on device
Date: Sat, 20 Jan 2018 22:20:08 +0000
Message-ID: <34091.c359206582@nixpkgs.nixlore.dev>
In-Reply-To: <34091@nixpkgs.nixlore.dev>
References: <34091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34091#issuecomment-359206582
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! 

My guess would be you are exhausting your /tmp directory because I doubt 2 GB is enough to build libreoffice.

It looks like the build on hydra failed yesterday but succeeded today. https://hydra.nixos.org/job/nixos/release-17.09/nixpkgs.libreoffice.x86_64-linux maybe try again? If you are still having to build pkgs like that, maybe post your configuration.nix so we can see if you are modifying the derivations.

Ryan
