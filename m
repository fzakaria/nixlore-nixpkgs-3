From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 14 Jan 2018 17:20:58 +0000
Message-ID: <33057.c357527006@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-357527006
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick: I suggest that we remove `addPassthru`, as we flipped it, it seems unlikely to be used outside nixpkgs (two call sites there), and `extendDerivation true` is easy enough.  (In any case, we should mention it in 18.03 release notes.)  What do you think?
