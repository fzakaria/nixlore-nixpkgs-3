From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: fix predictable interface names in initrd
Date: Tue, 14 Jul 2020 17:54:59 +0000
Message-ID: <79532.c658323884@nixpkgs.nixlore.dev>
In-Reply-To: <79532@nixpkgs.nixlore.dev>
References: <79532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79532#issuecomment-658323884
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nadrieril yes the interface names are kept from stage-1 to stage-2, AFAIU there's no more than a `pivot_root` between the two, no `rmmod` and `modprobe` that would reset the interface names. I've explained this in detail in this proposal https://github.com/NixOS/nixpkgs/pull/68953#issuecomment-573394801 ; note that I'm still using this code and it still works for me.
