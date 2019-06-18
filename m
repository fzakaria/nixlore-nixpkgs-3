From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bumblebee: allow legacy nvidia drivers
Date: Tue, 18 Jun 2019 12:13:58 +0000
Message-ID: <59780.c503077503@nixpkgs.nixlore.dev>
In-Reply-To: <59780@nixpkgs.nixlore.dev>
References: <59780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59780#issuecomment-503077503
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm now that I think about it this pr is probably useless since one can just do `boot.kernelPackages = pkgs: pkgs.linuxPackages.override (old: { nvidia_x11 = old.nvidia_x11_legacy390; })` and it will be picked up by bumblebee... I'm not so sure anymore if adding a separate option for this is a good idea
