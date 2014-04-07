From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken pkg-config patch for Requires.private
Date: Mon, 07 Apr 2014 20:20:26 +0000
Message-ID: <292.c39778380@nixpkgs.nixlore.dev>
In-Reply-To: <292@nixpkgs.nixlore.dev>
References: <292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292#issuecomment-39778380
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr: I've rechecked the situation and, although it has some drawbacks, I think the current patch is what is best for now. I still agree with @vcunat in that it would be nice to port the patch to latest version.

Full story: the problem is that the current pkg-config semantics doesn't allow to distinguish when a library uses a second library purely internally, i.e. public headers don't include headers from the depended lib, and when some of the public headers do include headers from the depended lib but no symbols should be used from it. Both fall into the Requires.private.

So, upstream behaviour looks for .pc files of private deps when using both --exists and --cflags (irrespective of --static usage). The current upstream patch fixes --exists, but still would fail if any package uses --cflags and one private dep is not found, which is what [https://github.com/NixOS/nixpkgs/commit/5bc2dc536d138611011baa147654d9fb1efddc29] fixes.

The problem with that patch is that it breaks packages that rely on upstream behaviour to pick cflags from private deps. However, they seem to be a minority, and the alternative would be, as @edolstra pointed out, to inflate pkgs with unnecessary dependencies. Patching or using vanilla pkgconfig for specific pkgs as we've been doing seems best to me.
