From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: enable Kerberos in non-fetchurl builds
Date: Sun, 17 Dec 2017 11:25:46 +0000
Message-ID: <29785.c352248864@nixpkgs.nixlore.dev>
In-Reply-To: <29785@nixpkgs.nixlore.dev>
References: <29785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29785#issuecomment-352248864
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only difference to closures I see is adding `libkrb5.out`, currently ~3 MiB.  If we separate `include/` -> `$dev`, it will only be adding ~2.2 MiB.  I think that would be OK, even for `fetchurl` (I solved the cycles).  For comparison, Debian and Fedora do have a dependency from curl to kerberos.

I have a WIP on the split.  I just need to check reverse dependencies that they don't break after that libkrb5 change.
