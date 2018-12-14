From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmdb: ship static library, too
Date: Fri, 14 Dec 2018 23:29:14 +0000
Message-ID: <52122.c447509315@nixpkgs.nixlore.dev>
In-Reply-To: <52122@nixpkgs.nixlore.dev>
References: <52122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52122#issuecomment-447509315
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there's the usual dilemma &ndash; keeping `*.a` with `*.so` will not be very nice for closures of the so-users.  Here it's only 100 KiB so it doesn't matter much, but perhaps we might devise some general strategy in time.

- - -

Moving to another output is nice, but I suspect it makes often problems due to some tools assuming there's only a single library directory for a given library, e.g. [the linker](https://github.com/NixOS/nixpkgs/issues/12085). Well possibly that particular tool could be fixed.

I expect the best way ATM of dealing with this would be to use separately built derivations for static and dynamic libraries, so you also get separate `*.pc` and such, and getting always only access to the one of the two that you want &ndash; perhaps via a standardized parameter.  There was some discussion here as well: https://github.com/NixOS/nixpkgs/pull/41935
