From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do you work around broken haskell packages?
Date: Sat, 28 Mar 2020 00:28:51 +0000
Message-ID: <83383.c605366987@nixpkgs.nixlore.dev>
In-Reply-To: <83383@nixpkgs.nixlore.dev>
References: <83383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83383#issuecomment-605366987
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also don't waste time with stack, in Nix/OS context it's completely redundant concept.

This is incorrect.

`stack` makes it easy to use past LTS releases (along with old compilers).  It also makes it easy to override single packages.  There is no super-easy way to do this with nix/nixpkgs.

It does this in a way that is not specific to Nix/NixOS, so you can easily collaborate with people who are not using Nix.

There is also nix-specific support built into stack, which can be convenient.

That said, it is often more "nixy" to get everything building without relying on stack.  In my experience, it makes it much easier to get builds running on CI, etc.
