From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Sun, 17 May 2020 22:57:11 +0000
Message-ID: <88023.c629873852@nixpkgs.nixlore.dev>
In-Reply-To: <88023@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-629873852
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>That's not what the documentation says, it only says the name should be pkgname-unstable-2014-09-23 - it does not say where the unstable comes from, whether from pname or version.

Well, it's kind of unclear. First it says:

>In Nixpkgs, there are generally three different names associated with a package:
>- The name attribute of the derivation (excluding the version part). This is what most users see, in particular when using **`nix-env`**.
>- The variable name used for the instantiated package in `all-packages.nix`, and when passing it as a dependency to other functions. Typically this is called the *package attribute name*. This is what Nix expression authors see. It can also be used when installing using **`nix-env -iA`**.
>- The filename for (the directory containing) the Nix expression.

So it seems reasonable to assume that when it later refers to "the name", the "(excluding the version part)" is implied, i.e. it's referring to what we'd now call `pname`. Furthermore, there is this sentence:

>Also append `"unstable"` to the name - e.g., `"pkgname-unstable-2014-09-23"`.

If "the name" was meant to refer to the entire `name` rather than `pname`, then appending `"unstable"` to "the name" would result in `"pkgname-2014-09-23-unstable"`. If "the name" was meant to refer to the `pname`, then it would result in `"pkg-name-unstable-2014-09-23"` which matches the example given. So I think it's safe to say that "the name" is intended to refer to `pname`.

However I agree with @eadwu and @emilazy that ideally the unstable-ness could be indicated in some other way, so that the `pname` doesn't change when nixpkgs switches between a stable released version and an intermediate untagged commit.

Another reason not to use option b) is that the docs specifically say:

>The version part of the name attribute *must* start with a digit (following a dash) — e.g., `"hello-0.3.1rc2"`.
