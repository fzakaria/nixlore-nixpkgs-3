From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 31 Mar 2015 17:58:09 +0000
Message-ID: <4678.c88188722@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-88188722
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could try to find the old ISO on the other computer (not near me now), but finding what exactly differs etc. is likely to be quite complex.

I think this non-determinism all comes from the fact that the source directory is copied into the ISO as the default channel, and the copy includes everything in the directory. We should at least remove .git.
