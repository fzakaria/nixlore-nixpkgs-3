From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64: Upgrading fails with "The bootloader cannot find the proper kernel image."
Date: Tue, 30 Oct 2018 02:43:01 +0000
Message-ID: <49399.c434151698@nixpkgs.nixlore.dev>
In-Reply-To: <49399@nixpkgs.nixlore.dev>
References: <49399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49399#issuecomment-434151698
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huzzah - I poked around a bit and I think the issue is with the 4.19 kernel. I forced my kernel from kernelPacakges_lastest to kernelpackages_4_18 and it appears to work correctly.

I was also able to reproduce by building the sd-image-aarch64.nix installer with my systems nixos. I'll see if it is reproducible at head.
