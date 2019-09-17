From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancing `lib.makeScope`
Date: Tue, 17 Sep 2019 22:53:14 +0000
Message-ID: <68967.c532432617@nixpkgs.nixlore.dev>
In-Reply-To: <68967@nixpkgs.nixlore.dev>
References: <68967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68967#issuecomment-532432617
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splicing is mentioned but not explained in the manual. I provide a quick explanation here.

- Source: https://github.com/NixOS/nixpkgs/blob/9566ec034b9515ba2487d3625664109b59ca46f1/pkgs/top-level/splice.nix
- Relevant bits of manual:
    - https://nixos.org/nixpkgs/manual/#chap-cross
    - https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies

Derivations expressed using `stdenv` have a build, host, and target platform. These attributes are, respectively, the platform on which a derivation is built, the platform on which it runs, and, for certain sorts of packages (e.g. a compilers), the platform which it targets.

When not cross-compiling, every derivation's build, host, and target platforms are the same. However, when cross-compiling, they differ. For example, a package which is cross-compiled from `x86_64-linux` to `aarch64-linux`, has (build, host, target) platforms at (`x86_64-linux`, `aarch64-linux`, `aarch64-linux`).

When I'm cross compiling a package which uses CMake and links against OpenSSL, I need to provide`makeDerivation` with a CMake derivation at (`*`, `x86_64-linux`, `aarch64-linux`) and an OpenSSL derivation at (`x86_64-linux`, `aarch64-linux`, `*`). Adjacent packages in the top-level Nixpkgs attrset have the same (build, host, target) as the package I'm expressing, so `callPackage` can provide me with the correct OpenSSL derivation. However, `callPackage` would provide me with a CMake that runs on `aarch64-linux`, which is not what I want.

One way to deal with this would be explicit references to `buildPackages` (e.g. `nativeBuildInputs = [ buildPackages.cmake ]`). This is a bit of a pain, and isn't convenient to override.

Instead, top-level Nixpkgs attrsets of every relevant (build, host, target) are "spliced" together into one attrset where each package has the extra attribute `__spliced`, which is an attrset with attributes `buildBuild`, `buildHost`, `buildTarget`, `hostHost`, `hostTarget`, and `targetTarget`. Each of those attributes holds the derivation of that package at the "offset" relative to the original derivation according to its name. The details here are confusing, but the point is, for a spliced package, `buildPackages.cmake` can be reached by `cmake.__spliced.buildHost`.

`makeDerivation` receives spliced packages via each of `buildInputs`, `nativeBuildInputs`, `depsBuildBuild`, etc., and retrieves the correct derivation using the `.__spliced` attribute.

(Note: currently `.__spliced.buildHost` and `.__spliced.hostTarget` are named `.nativeDrv` and `.crossDrv` respectively, but that's legacy and will change.)
