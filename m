From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go package support
Date: Fri, 27 Jun 2014 20:17:36 +0000
Message-ID: <3080.c47395467@nixpkgs.nixlore.dev>
In-Reply-To: <3080@nixpkgs.nixlore.dev>
References: <3080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3080#issuecomment-47395467
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have btcd building, which is the biggest thing I know of in pure go (so pure it builds on plan 9).

I have a script to generate package expressions, which is coming in very handy https://github.com/ehmry/nixpkgs/blob/buildGoPackage/maintainers/scripts/nix-generate-go-package.sh

The question I have now is what is the best way to deal with the phases, https://github.com/ehmry/nixpkgs/blob/buildGoPackage/pkgs/development/go-modules/generic/builder.sh

I expect someone will need to alter the build process and I'm not sure what expectations there are regarding that. I'm not opposed to moving the phase function definitions to a script in the nix store like with stdenv/setup, and then custom builders could start with something this, but I've not seen it done before.

```
source $stdenv/setup
source $buildGoPackage/setup
```

Suggestions?
