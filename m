From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Sun, 05 Aug 2018 20:48:05 +0000
Message-ID: <44515.c410546931@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410546931
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3. `PKG_CONFIG_PATH` is populated by [pkg-config setup hook](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/pkgconfig/setup-hook.sh) – nothing to do with meson.
4. Well, it is not listed in its expression, nor is it propagated by any of its dependencies.
5. Nope. Top-level here refers to `pkgs.gcc`, as opposed to `pkgs.buildPackages.gcc`. Usually, runtime dependencies go to `buildInputs` attribute and stdenv will take care of linking them correctly. If the dependency cannot be linked (for example libraries `dlopen`ed in run-time) you will need to do it manually. `inherit` will just pass the liburcu in an environment variable of the same name, see [nix pills](https://nixos.org/nixos/nix-pills/our-first-derivation.html).
6. You can use `dontUseMesonConfigure = true` attributes `dontUseMesonCheck = true` so you do not have to override the `setupHook`. But I would just rely on it. If it does not do the right thing it is a bug.
7. Inheriting it inside the derivation will do absolutely nothing, see 5. You need to add the dependency to `buildInputs` where it is picked up by `stdenv`. The first link is orthogonal, it is just a way of passing the dependency to the expression.
8. Just add the dependencies to `buildInputs` and pkg-config setup hook will do the right thing.
