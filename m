From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils is huge
Date: Sat, 01 Sep 2018 19:42:38 +0000
Message-ID: <44936.c417882565@nixpkgs.nixlore.dev>
In-Reply-To: <44936@nixpkgs.nixlore.dev>
References: <44936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44936#issuecomment-417882565
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, both guessed causes play a role.  Using all dynamic (from the separate libs), I get on ~110 MiB total with all targets.  ~50 MiB of `ldscripts` is conspicuous in there.  ~27 MiB from the two libraries could be shared with other packages, with some small adjustment of stdenv bootstrap, but such packages are few, so that's probably not a significant advantage.

I suppose we don't need all the targets in the default version.
