From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BCC tries to link against wrong kernel
Date: Sat, 13 Aug 2016 16:47:55 +0000
Message-ID: <17683.c239630304@nixpkgs.nixlore.dev>
In-Reply-To: <17683@nixpkgs.nixlore.dev>
References: <17683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17683#issuecomment-239630304
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trouble is that bcc doesn't appear to be in the NixOS channel, so adding it to systemPackages leads to a not-found error. Nixpkgs includes a different kernel version, so bcc (which live-compiles kernel modules) builds against the wrong kernel version.

I've been considering writing an expression that knits together bcc from nixpkgs with the kernel from nixos, which would work as a one-off, but I wonder about the general case
