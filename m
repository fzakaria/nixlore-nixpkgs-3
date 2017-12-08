From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Intel Parallel Studio stdenv
Date: Fri, 08 Dec 2017 04:30:20 +0000
Message-ID: <32434.c350169428@nixpkgs.nixlore.dev>
In-Reply-To: <32434@nixpkgs.nixlore.dev>
References: <32434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32434#issuecomment-350169428
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, packages are nonfree, unless specified otherwise. However, to avoid confusion, nonfree packages are typically explicitly marked as such, via `meta.license = stdenv.lib.licenses.unfree;`.

> Would that get enforced correctly for users who try to use a parallel studio stdenv but have allowUnfree = false?

Yes, they will have to toggle the flag to proceed.

> I'm guessing this could be exposed as iccStdenv?

I think so, however this name doesn't reflect that it's a function that returns the actual `iccStdenv` when given the license as input.
