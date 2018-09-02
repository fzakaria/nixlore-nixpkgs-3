From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] idea: move meta to each package
Date: Sun, 02 Sep 2018 12:44:40 +0000
Message-ID: <45948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45948
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix edit boost

currently edits generic.nix, leaving the user a bit confused about where
a specific boost version is defined. This is because Nix internally uses
`builtins.unsafeGetAttrPos "description" package.meta` to find the file
a package is from.

Additionally, I think it is possible for OfBorg to ping maintainers if the
maintainers are listed closer to the expressions being modified.

A con is obviously the duplication of meta fields.

A pro is the simplification of the meta: not having to do version comparisons in a generic location, for example.

cc @vcunat @peti @dezgeg @edolstra @Ericson2314 @dtzWill 

What do y'all think? This PR is for Boost-only, but we could easily apply the same idea and improve the experience for many other packages with a "generic" home:

```
"position": "pkgs/development/libraries/boost/generic.nix:89"
      "position": "pkgs/development/libraries/boost/generic.nix:89"
      "position": "pkgs/development/libraries/boost/generic.nix:89"
      "position": "pkgs/development/libraries/boost/generic.nix:89"
      "position": "pkgs/development/libraries/boost/generic.nix:89"
      "position": "pkgs/development/libraries/boost/generic.nix:89"
      "position": "pkgs/development/libraries/boost/generic.nix:89"
      "position": "pkgs/development/libraries/boost/generic.nix:89"
      "position": "pkgs/development/libraries/boost/generic.nix:89"
      "position": "pkgs/development/libraries/boost/generic.nix:89",
      "position": "pkgs/development/libraries/botan/generic.nix:46",
      "position": "pkgs/development/libraries/botan/generic.nix:46",

      "position": "pkgs/servers/nosql/cassandra/generic.nix:65"
      "position": "pkgs/servers/nosql/cassandra/generic.nix:65"
      "position": "pkgs/servers/nosql/cassandra/generic.nix:65"
      "pkgs/development/libraries/celt/generic.nix:17"
      "position": "pkgs/development/libraries/celt/generic.nix:17"
      "position": "pkgs/development/libraries/celt/generic.nix:17"
      "position": "pkgs/tools/filesystems/ceph/generic.nix:171"
      "position": "pkgs/tools/filesystems/ceph/generic.nix:171"
      "position": "pkgs/development/libraries/db/generic.nix:48"
      "position": "pkgs/development/libraries/db/generic.nix:48"
      "position": "pkgs/development/libraries/db/generic.nix:48"
      "position": "pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix:4"
      "position": "pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix:4"
      "position": "pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix:4"
      "position": "pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix:4"
      "position": "pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix:4"

      "position": "pkgs/development/interpreters/elixir/generic-builder.nix:65"
      "position": "pkgs/development/interpreters/elixir/generic-builder.nix:65"
      "position": "pkgs/development/interpreters/elixir/generic-builder.nix:65"

      "position": "pkgs/development/interpreters/erlang/generic-builder.nix:107"
      "position": "pkgs/development/interpreters/erlang/generic-builder.nix:107"
      "position": "pkgs/development/interpreters/erlang/generic-builder.nix:107"
      "position": "pkgs/development/interpreters/erlang/generic-builder.nix:107"
      "position": "pkgs/development/interpreters/erlang/generic-builder.nix:107"
      "position": "pkgs/development/interpreters/erlang/generic-builder.nix:107"
      "position": "pkgs/development/interpreters/erlang/generic-builder.nix:107"
      "position": "pkgs/development/libraries/ffmpeg/generic.nix:196"
      "position": "pkgs/development/libraries/ffmpeg/generic.nix:196"
      "position": "pkgs/development/libraries/ffmpeg/generic.nix:196"
      "position": "pkgs/misc/gnuk/generic.nix:48"
      "position": "pkgs/misc/gnuk/generic.nix:48",
      "position": "pkgs/misc/gnuk/generic.nix:48",
 21 58.8M   21 12.8M    0     0   170k      0  0:05:53  0:01:17  0:04:36  205k      "description": "A generic backend for GNUstep",
      "position": "pkgs/development/libraries/gnutls/generic.nix:71"
      "position": "pkgs/development/libraries/gnutls-kdh/generic.nix:78"
      "position": "pkgs/development/go-modules/generic/default.nix:79"
      "position": "pkgs/development/go-modules/generic/default.nix:79"
      "position": "pkgs/development/go-modules/generic/default.nix:79"
 "position": "pkgs/development/go-modules/generic/default.nix:79"
      "position": "pkgs/development/go-modules/generic/default.nix:79"
      "position": "pkgs/development/go-modules/generic/default.nix:79"
      "position": "pkgs/development/go-modules/generic/default.nix:79"
      "position": "pkgs/development/compilers/mono/generic.nix:90",
      "position": "pkgs/development/compilers/mono/generic.nix:90",
      "position": "pkgs/development/compilers/mono/generic-cmake.nix:87",
      "position": "pkgs/development/compilers/mono/generic-cmake.nix:87",
      "position": "pkgs/development/compilers/mono/generic-cmake.nix:87",
      "position": "pkgs/development/compilers/mono/generic-cmake.nix:87",
```

(and more)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45948
base-commit: a9a8043b9bea34e86bfd15122cebef30a1acc157
