From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [WIP] Add erlang modules based on Hex.pm and rebar3
Date: Thu, 10 Dec 2015 20:50:14 +0000
Message-ID: <11614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11614
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Nix community

I am working on getting Erlang packages into Nix and here's my first stab at the problem. This establishes basic build functions and provides 5 Erlang packages. The approach is similar to what is done for Haskell. Here are main points:
- use Hex.pm as a source of tarballs (that's the only reasonable package respository for Erlang AFAIK)
- use rebar3 (alpha-quality version of rebar Erlang built tool which works with Hex.pm)
- aim at automatically importing all of newest packages on Hex (including their transitive closures) use not-yet-developed set of tools

Things which need to be done here before thix PR can be submitted:
- provide rebar3 a snapshot of "hex package registry" to avoid call to "rebar3 update" during package build (this breaks hermeticity!)

Further work:
- automate creation of pkgs/development/erlang-modules/hex/*.nix files based on rebar.config
- fetch all packages from hex.pm and create .nix files for them
- figure out how to deal with conflicting dependencies and diamond dependency graph
- figure out how if to provide multiple versions of the same package
- implement support for Elixir
- instigate discussion with Erlang community about some sort of LTS package set
- and much more along the way...

I'd love to hear some initial comments on the code to get guidance. This is my first Nixpkgs contribution.

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11614
base-commit: f7006cd23bdfafa89538032d27b959fbac256cb4
