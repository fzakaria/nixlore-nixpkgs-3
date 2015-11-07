From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: core packages: long interpreter lines with long nix store path prefix
Date: Sat, 07 Nov 2015 07:22:26 +0000
Message-ID: <10854.c154648805@nixpkgs.nixlore.dev>
In-Reply-To: <10854@nixpkgs.nixlore.dev>
References: <10854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10854#issuecomment-154648805
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's about ELF but about shebang lengths (note the error is in gcc _wrapper_). When we patchShebang to _absolute_ `bin/env`, you get the nix store prefix _twice_ in the line. I this case the prefix is far too long, as the typical limit is 127 characters (imposed by the kernel). I think we've discussed the issue here already, but I'm unable to find it.

As suggested, PRoot would have additional advantage of being able to get binaries from Hydra.
