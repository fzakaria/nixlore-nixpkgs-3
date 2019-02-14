From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.nixosTests doesn't make sense
Date: Thu, 14 Feb 2019 18:36:03 +0000
Message-ID: <50301.c463740326@nixpkgs.nixlore.dev>
In-Reply-To: <50301@nixpkgs.nixlore.dev>
References: <50301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50301#issuecomment-463740326
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we even have nixosTests to begin with? It seems like it violates the separation between nixos and nixpkgs. If you want to have a reference from nixpkgs to the nixos test, why not just use a string? So you could do:

```
meta.tests = [ "nixos/tests/acme.nix" ];
```

The current architecture is misguided IMO. Nixpkgs shouldn't import NixOS at all.
