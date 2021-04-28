From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Wed, 28 Apr 2021 11:17:49 +0000
Message-ID: <59914.c828372617@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-828372617
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JenniferPadilla I don't have the answer for you, but when I had to bisect a kernel (that's also how I found this bug), I worked around it by bisecting + building "outside of nix", that is, I prepared the build environment nix-shell _once_, and ran `make -j` in `git bisect`, to quickly build successive kernels, instead of doing a full `nix-build` every time.
