From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Tue, 30 Dec 2014 10:57:47 +0000
Message-ID: <2281.c68347606@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-68347606
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started with stdenv, but perl is still a problem. One thing was that the already-merged patches weren't carried to 5.20 version, which was easy to fix, but I also found other impurities (hostname and other stuff). Perl seems really determined to collect all sorts of information into the output. I still haven't managed to fix all.

I'm comparing builds from two machines: chrooted NixOS, and non-chrooted Fedora.
