From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] Add erlang modules
Date: Sat, 12 Dec 2015 13:16:11 +0000
Message-ID: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Nix community

This is rebase of #11614

I am working on getting Erlang packages into Nix and here's my first stab at the problem. The approach is similar to what is done for Haskell. Here are main points:
- use Hex.pm as a source of tarballs (that's the only reasonable package respository for Erlang AFAIK)
- use rebar3 (beta-quality version of rebar Erlang built tool which works with Hex.pm)
- aim at automatically importing all of newest packages on Hex (including their transitive closures) use not-yet-developed set of tools

This establishes basic build functions and provides 5 Erlang packages and 1 rebar3 plugin.  Implemented features:
- `buildHex` which automates definition of Erlang packages to be fetched from Hex.pm CDN
- support building packages which depend on other Erlang packages
- support adding rebar3 plugins for compilation of packages
- support building of packages with ports (using rebar3-pc plugin)

Rebar3 depends on a concept of registry, which is usually fetched from S3. I've created a separate github repo in which I plan to snapshot that single file from S3 (to be done automatically using 

Rebar3 is imported separately from rebar2 since they are very different. @the-kenny 

Further work:
- automate creation of pkgs/development/erlang-modules/hex/*.nix files based on rebar.config
- fetch all packages from hex.pm and create .nix files for them
- figure out how to deal with conflicting dependencies and diamond dependency graph
- figure out how if to provide multiple versions of the same package
- implement support for Elixir
- implement support for nix-shell using ERL_LIBS
- instigate discussion with Erlang community about some sort of LTS package set
- and much more along the way...

I'd love to hear some initial comments on the code to get guidance. This is my first Nixpkgs contribution.

Thanks!

@sjmackenzie @peti @7c6f434c @pSub @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11651
base-commit: 8fb2141a69602dbb67bf75d061cd94356d2ec79e
