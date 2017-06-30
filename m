From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] rust uplift for 17.03
Date: Fri, 30 Jun 2017 09:28:05 +0000
Message-ID: <26970.c312221032@nixpkgs.nixlore.dev>
In-Reply-To: <26970@nixpkgs.nixlore.dev>
References: <26970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26970#issuecomment-312221032
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 @bennofs @sjmackenzie @seitz
the plan is this: cargo creates a `cargo.lock` file. we write a simple rust application, called `cargo2nix`, which generates a `cargo.lock.nix` file from it. 

# cargo2nix internal

1. `cargo2nix` additionally has a small database, a nix attribute set, where we map additional system dependencies as `sqlite` for packages like `rusqlite` which requires `libsqlite3-sys ^0.8` which assumes `sqlite-dev` to be present. 

2. later on: `cargo.lock.nix` file is commited into nixpkgs alongside the respective packaged project using it. in comparison, this is what we do for `yarn2nix` for our nixcloud-frontend in the javascript world.

note: cargo is then _only_ used for generating the `cargo.lock.nix` file and during project build _never_ called again.

# references

what has been created in https://github.com/NixOS/nixpkgs/pull/24991/files looks similar to https://github.com/nixcloud/nixcrates/blob/master/default.nix . 

we are going build something like `buildRustPackage` which builds all single dependencies, listed in `cargo.lock.nix` first,  then links them all with the project object into the final ELF binary. historically this would be done by cargo and is a constant source of pain in nixos. in `nixcrates`, for reference, we already engineered the part where the build happens without any cargo involvement. the `nixcrates` drawback is that semver is ignored and we are duplicating the code of dependency calculation which would be done by cargo. 

i strongly encourage to use the dependency calculator of `cargo` and not to duplicated the code as we did in `nixcrates` because it avoids to have two sources of errors when building targets using cargo, on say ubuntu, and using `nixcrates` with `nix`.

# todo

yet we have to check if `cargo.lock` already holds all the information we need to build a `cargo2nix` tool with. a first glimples looked promising. however, if that does not hold true, we would extend `cargo` with a plugin which would ouput what we required for making the `cargo2nix` tool.
