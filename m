From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral: v2019-03-03 -> v2019-08-15
Date: Sat, 14 Sep 2019 10:48:34 +0000
Message-ID: <65354.c531469869@nixpkgs.nixlore.dev>
In-Reply-To: <65354@nixpkgs.nixlore.dev>
References: <65354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65354#issuecomment-531469869
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lboklin I'm looking at this now, but I'm a bit confused, this is what's in `pkgs/top-level/all-packages.nix`:
> 
> ```
> qtkeychain = callPackage ../development/libraries/qtkeychain {
>   withQt5 = true;                                                               
> };                  
> ```
> 
> So I don't see why the change you suggested would be necessary or have any effect?

That's in `mkLibsForQt5`, not actually the top-level definition for `qtkeychain`, which doesn't set `withQt5 = true;`.
