From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries are not stripped
Date: Sat, 07 Jan 2017 01:56:51 +0000
Message-ID: <21667.c271054516@nixpkgs.nixlore.dev>
In-Reply-To: <21667@nixpkgs.nixlore.dev>
References: <21667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21667#issuecomment-271054516
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly.  So far we've only been stripping debugging symbols (`-S`), not other things, at least by default.  Perhaps `--strip-unneeded` will be better.  I don't know enough about such stuff...

For standalone executables a full strip might work, but libraries would get unusable by that AFAIK.  See https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/strip.sh
