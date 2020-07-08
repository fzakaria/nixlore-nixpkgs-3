From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Wed, 08 Jul 2020 19:19:23 +0000
Message-ID: <67510.c655706736@nixpkgs.nixlore.dev>
In-Reply-To: <67510@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#issuecomment-655706736
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcardiff Almost transparent Nix support is possible with the following:

- The lock file format needs to be parseable with Nix. While custom parsers can be written, this is difficult and error-prone as Nix isn't made for parsing, there are also no parsing libraries. So ideally a builtin parser should be usable, which are currently only `builtins.fromJSON` and `builtins.fromTOML`. So the lock file being JSON or TOML would be best and fastest.
- The lock file needs to include content hashes for all dependencies. This is a bit of a problem though, because a lot of tarballs (e.g. the ones GitHub produces) change over time, which is why in Nix uses the hash of the _unpacked_ directory (see [here](https://github.com/NixOS/nixpkgs/blob/1ceecdd109d0c30fd48fc6af295d9c8b05d6c6c6/pkgs/build-support/fetchzip/default.nix#L1-L6)) instead. We can't hash directories though, so Nix actually first packs the directory into a deterministic NAR (Nix ARchive) format, from which it can compute and check the hash. So for hashes in a lock file to be usable by Nix, they need to be hashes over the NAR format. Since crystal probably shouldn't depend on Nix to compute these hashes, the NAR format could be implemented in crystal instead. [Here](https://github.com/NixOS/nix/blob/7d8d78f06a637ba6b75285d299b07b81279c422f/src/libutil/archive.cc) is the reference implementation in Nix's source. Consequently, the hashes should then be under a `narHash` field in the lock file.
- The format of the hashes is ideally [SRI](https://www.w3.org/TR/SRI/#the-integrity-attribute), which Nix [recently](https://nixos.org/nix/manual/#ssec-relnotes-2.2) gained support for.

The only project I know of that has transparent Nix support is [poetry](https://github.com/python-poetry/poetry) using [poetry2nix](https://github.com/nix-community/poetry2nix) which only exposes a set of Nix functions for building poetry projects without any code generation necessary. This is also what allows poetry2nix to be used in nixpkgs by just checking in the project and lock file. For poetry I believe they don't need to mess with NAR hashes because all dependencies are downloaded from pypi's servers, which probably don't ever update tarballs (unlike e.g. GitHub).

Pinging @adisbladis as poetry2nix author, and who pushed poetry towards making their lock files Nix compatible.
