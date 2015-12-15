From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Tue, 15 Dec 2015 16:12:36 +0000
Message-ID: <8186.c164811949@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-164811949
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie In the case of Rust libraries that need to be a build product by themselves, because they expose a C-compatible ABI and are meant to be used by a non-Rust program, this currently presents a bit of a problem because Cargo recommends **not** to include a `Cargo.lock`, but we need it in order to provide a reproducible build.

My suggestion is that you create a `Cargo.lock` file yourself, add it to the same directory as the Nix file containing your `buildRustPackage` expression, and then include something like this in your `buildRustPackage` derivation:

``` nix
  buildRustPackage {
#   (...)
    postPatch = "cp ${./Cargo.lock} $sourceRoot/";
#   (...)
  }
```

Please note that I haven't tested this so I might have made a mistake.

An additional note: you could use instead the `patchPhase` hook, but I don't recommend it because if you later add a patch to the `patches` attribute, the patch will not be applied (because you've overriden the `patchPhase` to do something else).

If someone has a better idea, please share!
