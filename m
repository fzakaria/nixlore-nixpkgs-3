From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BEAM packages support umbrella tracking issue (Erlang, Elixir, LFE, etc.)
Date: Tue, 15 Dec 2015 17:59:00 +0000
Message-ID: <11748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11748
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am starting this issue to track progress of the effort started in #11651. I will be updating this issue with further developments and my implementation plans. If someone wants to jump in and work on it, please let me know (here or privately) to avoid work duplication.

## Assumptions

I am working on getting Erlang packages into Nix. The approach is similar to what is done for Haskell. Here are main points:
- use Hex.pm as a source of tarballs (that's the only reasonable package respository for Erlang AFAIK)
- use rebar3 and Mix as foundation
- aim at automatically importing all of newest packages on Hex (including their transitive closures) use not-yet-developed set of tools
- packages should include both source code and bytecode files

## Current status (2017-09-24)

The following basic features are implemented already:
- `fetchHex` automates fetching packages from Hex.pm CDN
- `buildHex` which automates definition of Erlang packages to be fetched and built from Hex.pm CDN
- `buildMix` to build Mix packages
- support building packages which depend on other Erlang packages
- support adding rebar3 plugins for compilation of packages
- support building of packages with ports (using rebar3-pc plugin)
- implemented hermetic bootstrap and build for rebar3
- two versions of rebar3 are provided:
  - `rebar3` is one with applied patch which makes it hermetic (forbids any attempts to download stuff from the internet)
  - `rebar3-open` which is unmodified version of rebar3
- implemented support for nix-shell using ERL_LIBS (just run `nix-shell -A erlangPackages.lager.env`) #11818
- [NEEDS UPDATE] `hex2nix` automates creation of `pkgs/development/erlang-modules/hex-packages.nix` file based on hex.pm registry, which includes all buildable versions of packages, including multiple versions of the packages
- `doc/erlang-users-guide.xml` contains documentation
- support for multiple erlang versions
- support for Elixir and LFE
- support building Elixir/LFE and all packages from hex-packages.nix with various Erlang versions.

Rebar3 depends on a concept of registry, which is usually fetched from S3. I've created a separate [github repo](https://github.com/gleber/hex-pm-registry-snapshots) in which I plan to snapshot that single file from S3. This is automated in https://github.com/erlang-nix/hex-pm-registry-snapshots/blob/master/update.sh

## Further work

### Short term

- extract out of hex2nix Nix expression creation for Erlang/Mix packages into a common library;  
- adapting hex2nix to use the common library;
- reuse the library to implement rebar2nix as a rebar3_nix plugin able to create shell.nix and default.nix in two modes:
  - self-contained with all deps explicitly written in the default.nix (like in https://github.com/NixOS/nixpkgs/blob/b1140f92ccf83aad933e2a25f94206f71b9a710f/pkgs/development/tools/build-managers/rebar3/default.nix#L10 ) - useful e.g. to upgrade rebar3 and mix in nixpkgs
  - reusing beamPackages as much as possible - the default mode;
- implement mix2nix (or a mix plugin) doing equivalent of rebar3_nix;
- add "shell" command to both rebar3 and mix plugins to enter a self-contained shell mode with a specific OTP version and all deps available in PATH and in ERL_LIBS
- upgrading all of the non-mass-imported Beam packages in nixpkgs using the self-contained mode;
- upgrade the mass-imported beamPackages using the default mode.

### Long term

- implement running tests as part of the build
- investigate if it makes sense to provide "binary" and/or "binary and sources" or just "sources" packages (there are some packages on Hex which provide some binaries which are useful to be put into user's environment)
- investigate integration Erlang releases with Nix ecosystem
- instigate discussion with Erlang community about some sort of LTS package set

## Support for `nix-env`

Support for `nix-env` has been discouraged by @peti and @domenkozar as unsustainable and giving very little benefits.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11748
