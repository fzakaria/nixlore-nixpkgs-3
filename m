From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do you work around broken haskell packages?
Date: Sat, 28 Mar 2020 00:47:33 +0000
Message-ID: <83383.c605369951@nixpkgs.nixlore.dev>
In-Reply-To: <83383@nixpkgs.nixlore.dev>
References: <83383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83383#issuecomment-605369951
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also don't waste time with stack, in Nix/OS context it's completely redundant concept.
> 
> This is incorrect.

Well, opinionated at least :) I'm talking about **Nix/OS** context and my experience.

> 
> `stack` makes it easy to use past LTS releases (along with old compilers). It also makes it easy to override single packages. There is no super-easy way to do this with nix/nixpkgs.
> 

You can do the same with Nix and pinned `nixpkgs`.

> It does this in a way that is not specific to Nix/NixOS, so you can easily collaborate with people who are not using Nix.
 
That's a valid point but you can easily install Nix in most environments and it can be as easily removed as everything is stored in `/nix/store`. It also depends on the complexity of the project - like if you manage to keep up with the ecosystem then there's no problem to build your package with either tool or even with plain `cabal`. Sure the situation is completely different when you have tons of dependencies which needs overrides / specific versions.

> There is also nix-specific support built into stack, which can be convenient.

The problem I have with this is it actually makes it more complex than just using `cabal2nix` or `callCabal2nix`.

> That said, it is often more "nixy" to get everything building without relying on stack. In my experience, it makes it much easier to get builds running on CI, etc.

Yes, also easier to maintain, deploy, reproduce.

@cdepillabout we shouldn't derail this issue into ideological discussion, better use #nixos-chat or Discourse for that.
