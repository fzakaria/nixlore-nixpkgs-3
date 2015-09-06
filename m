From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Sun, 06 Sep 2015 18:15:13 +0000
Message-ID: <9682.c138105069@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-138105069
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Single-version policy

We keep multiple versions in nixpkgs only when there's a good reason to. Nix _is able_ to handle any number of versions/configurations, but on the other hand it's much more convenient when all (or most) use just a single one. It leads to better sharing of the effort in many respects: simplified maintenance, testing, sharing of the binaries, etc. It's what most distros do. (Only gentoo diverges from the big ones I know, and they pay a price for it.)

When we do create more variants, we just name them (attribute paths), e.g. `gcc48` and `gcc49` or `ffmpeg` and `ffmpeg-full`.

Only now, we build on the order of 40 thousand packages on the build farm (counting platform variants, etc.), but the number of active contributors is only in dozens. http://hydra.nixos.org/jobset/nixpkgs/trunk

##### Identical environments

If you're concerned about _identical_ environments, you need to also have the same nixpkgs version, that's for sure ;-) To be certain, you can just copy those by `nix-copy-closure`. Note that version numbers of direct dependencies don't contain all the information at all.
