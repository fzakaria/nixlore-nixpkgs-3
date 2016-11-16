From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug symbols not available despite following manual
Date: Wed, 16 Nov 2016 11:59:31 +0000
Message-ID: <18538.c260928939@nixpkgs.nixlore.dev>
In-Reply-To: <18538@nixpkgs.nixlore.dev>
References: <18538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18538#issuecomment-260928939
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I've meant trying method described in #10721 with using `.overrideAttrs` instead of `overrideDerivation`.

The docs for `debug-info` module has been updated: https://github.com/aneeshusa/nixpkgs/blob/master/nixos/modules/config/debug-info.nix#L12-L29

Try this on master:

``` nix
let # fix syntax highlight
  nixpkgs.config.packageOverrides = pkgs: {
    libffi = pkgs.libffi.overrideAttrs (attrs: {
      separateDebugInfo = true;
    });
  };
```
