From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override a package for all of nixpkgs *except for* a small number of packages?
Date: Sat, 19 Nov 2016 20:02:55 +0000
Message-ID: <20543.c261736061@nixpkgs.nixlore.dev>
In-Reply-To: <20543@nixpkgs.nixlore.dev>
References: <20543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20543#issuecomment-261736061
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd write this more easily as

``` nix
let # fix higlighting
  packageOverrides = pkgs: rec {
    openssl = pkgs.libressl;
    inherit (pkgs) nodejs cyrus_sasl;
  };
```

but it doesn't work. I think it _should_ work; I can't see where's the catch now.
