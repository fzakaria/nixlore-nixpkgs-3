From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Wed, 12 Feb 2020 00:45:17 +0000
Message-ID: <79877.c584949864@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-584949864
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah so I'm pretty sure now. This only works due to the fact that `callPackageWith` has knowledge of all available packages in addition to the function arguments. To implement this in Nix would mean to implement `callPackageWith` as a builtin. Since this function depends on many other things however, this would mean implementing pretty much all of `lib/customisation.nix` as builtins. That might not even be too unreasonable, so if anybody wants to do this feel free.

Edit: Though really, there's not much benefit to implementing this in Nix with something like `builtins.callPackageWith`, because the only use of that builtin would be as `lib.callPackageWith = builtins.callPackageWith`. It's not functionality that can reasonably be introduced into the syntax of the language, so it's only something available with such a `callPackageWith` function, at which point people may as well use the one from nixpkgs. This is in contrast with builtins like `builtins.isFunction` and `builtins.sort`, which are builtins because it's not possible to implement them otherwise or it would be too slow respectively.
