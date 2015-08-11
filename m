From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.updateName: use a different mechanism
Date: Tue, 11 Aug 2015 17:37:09 +0000
Message-ID: <9203.c129983418@nixpkgs.nixlore.dev>
In-Reply-To: <9203@nixpkgs.nixlore.dev>
References: <9203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9203#issuecomment-129983418
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea. `overrideDerivation` is an ugly, inefficient hack that we shouldn't rely on in Nixpkgs itself. (It's fine for ad-hoc modifications in ~/.nixpkgs/config.nix.)

The clean solution is to compute the correct name in the Nix expression for the package, e.g.

```
mkDerivation {
  name = "bash-" + optionalString interactive "interactive-" + ...;
}
```

Also, I don't think it's that confusing. The goal is to disambiguate names for `nix-env`, which it does.
