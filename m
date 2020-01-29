From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pueue
Date: Wed, 29 Jan 2020 14:37:35 +0000
Message-ID: <65723.c579784314@nixpkgs.nixlore.dev>
In-Reply-To: <65723@nixpkgs.nixlore.dev>
References: <65723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65723#issuecomment-579784314
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thanks @Nukesor, much appreciated.

Here's the expression I'm using:
```nix
pueue = pkgs.rustPlatform.buildRustPackage rec {
  pname = "pueue";
  version = "0.1.2";
  src = pkgs.fetchFromGitHub {
    owner = "Nukesor";
    repo = "pueue";
    rev = "b0f7015b155a03d961c30e484476f3fc23f256db";
    sha256 = "0hp5ri8mcvbmnwprsfqwprr31xv0qpd0ack96zs3nj0lf2l14g2p";
  };
  cargoSha256 = "1idjl1qlln5db1fs4dpsisymsxfz2s7qgzc0pkx8i6y415nvvwaw";
  verifyCargoDeps = true;
  meta = with pkgs.stdenv.lib; {
    description =
      "A command-line task management tool for sequential and parallel execution of long-running tasks.";
    homepage = "https://github.com/Nukesor/pueue";
    license = licenses.mit;
    platforms = platforms.unix;
  };
};
```
When I build it I get a build failure in the `bytes` dependency of all things:
```
error: `core::slice::<impl [T]>::len` is not yet stable as a const fn
   --> /build/pueue-0.1.2-vendor/bytes/src/bytes.rs:130:18
    |
130 |             len: bytes.len(),
    |                  ^^^^^^^^^^^

error: aborting due to previous error

error: Could not compile `bytes`.
warning: build failed, waiting for other jobs to finish...
error: build failed
```
It looks like `pueue` CI is red for this build too, but for a different reason: [build #81](https://travis-ci.org/nukesor/pueue/builds/625977667)

Is this error familiar to you? If not it might be something about how `buildRustPackage` works in Nix. My main hunch is that I'm implicitly using a `rustc` that does not meet the Rust>=1.39 constraint of  `pueue`.
