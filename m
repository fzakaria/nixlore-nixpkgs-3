From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `nix-env -i` to install (Python) libraries should generate a warning message.
Date: Wed, 19 Oct 2016 15:47:17 +0000
Message-ID: <19692.c254854221@nixpkgs.nixlore.dev>
In-Reply-To: <19692@nixpkgs.nixlore.dev>
References: <19692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19692#issuecomment-254854221
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also applies to other packaging systems, not just python.

It also possible to get similar beginner-unfriendly behaviour when using `nix-shell`.
```
$ nix-shell -p ghc haskellPackages.acme-box
$ ghc -e 'import Acme.Box'

<no location info>: error:
    Could not find module ‘Acme.Box’
    It is not a module in the current program, or in any known package.
```
