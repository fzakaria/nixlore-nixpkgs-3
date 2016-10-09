From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.0.1: Loading temp shared object failed
Date: Sun, 09 Oct 2016 13:42:19 +0000
Message-ID: <18558.c252487035@nixpkgs.nixlore.dev>
In-Reply-To: <18558@nixpkgs.nixlore.dev>
References: <18558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18558#issuecomment-252487035
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK hardening seems to cause the problem because if I extend the derivation arguments with: 

``` nix
{ } // (if lib.hasPrefix "16.09" lib.nixpkgsVersion
        then { hardeningDisable = [ "bindnow" ]; }
        else {})
```

the package builds successfully using `nix-build`!

Now I just need to figure out how to get it building in a `nix-shell`. Any ideas how to disable the `bindnow` hardening flag inside a nix-shell?
