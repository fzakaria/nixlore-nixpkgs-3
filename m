From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Allow overriding the derivation of neovim even through the c...
Date: Mon, 03 Jul 2017 07:49:45 +0000
Message-ID: <27056.c312574141@nixpkgs.nixlore.dev>
In-Reply-To: <27056@nixpkgs.nixlore.dev>
References: <27056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27056#issuecomment-312574141
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When using the neovim configuration options, the neovim derivation gets replaced by a wrapper that links to the actual neovim derivation output. In doing so, it hides the normal neovim derivation.

In my opinion a wrapper should always be returned for the sake of consistency.

> The problem is that if one wants to override an attribute of the underlying neovim (say, to patch it), using overrideAttrs will instead modify the wrapper, which is not the desired behavior.

`overrideAttrs` should override the call to `stdenv.mkDerivation` of the derivation that is returned. If it returns the wrapped one, then `overrideAttrs` should override that. 

> This PR makes it so that calling pkgs.neovim.overrideAttrs always overrides the expected derivation, even when neovim gets configured before of after.

Maybe its better to have an `overrideNeovim` method then instead for overriding the underlying derivation.

Anyway, I don't use `neovim` and don't know how its build.
