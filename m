From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 14 Jan 2018 18:11:42 +0000
Message-ID: <33057.c357530220@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-357530220
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performance: very nice overall.  `nix-env -qa` isn't noticeably affected for me.  `nix-instantiate --eval --strict --show-trace ./maintainers/scripts/eval-release.nix > /dev/null` consumes ~4 % more memory but is ~16 % faster (!), supposedly thanks to the increased laziness.

I'm inclined to merge as it is, perhaps after agreeing on the `addPassthru` nitpick.  I'd leave `checkMetaRecursively` as it is for now; (maybe with a note that) we can improve its precision later.
