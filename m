From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overrideScope on haskell-ng packages only passes in Haskell package arguments
Date: Fri, 06 Feb 2015 04:56:32 +0000
Message-ID: <6192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6192
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a Haskell package expression accepts anything that isn't a Haskell package in its argument list, it won't be passed in:

```
error: while evaluating anonymous function at /Users/joelteon/.dev/Haskell/webapp2/shell.nix:1:1, called from undefined position:
while evaluating the attribute ‘build."${ghc}"."${(builtins).currentSystem}"’ at /Users/joelteon/.dev/nixpkgs-dev/lib/attrsets.nix:135:44:
while evaluating anonymous function at /Users/joelteon/.dev/Haskell/webapp2/shell.nix:10:27, called from /Users/joelteon/.dev/nixpkgs-dev/lib/attrsets.nix:135:52:
while evaluating ‘overrideDerivation’ at /Users/joelteon/.dev/nixpkgs-dev/lib/customisation.nix:34:29, called from /Users/joelteon/.dev/Haskell/webapp2/shell.nix:25:10:
while evaluating ‘addPassthru’ at /Users/joelteon/.dev/nixpkgs-dev/lib/customisation.nix:109:22, called from /Users/joelteon/.dev/nixpkgs-dev/lib/customisation.nix:37:8:
while evaluating ‘overrideScope’ at /Users/joelteon/.dev/nixpkgs-dev/pkgs/development/haskell-modules/default.nix:46:25, called from /Users/joelteon/.dev/Haskell/webapp2/shell.nix:13:20:
while evaluating ‘callPackageWithScope’ at /Users/joelteon/.dev/nixpkgs-dev/pkgs/development/haskell-modules/default.nix:45:42, called from /Users/joelteon/.dev/nixpkgs-dev/pkgs/development/haskell-modules/default.nix:46:28:
while evaluating ‘callPackageWith’ at /Users/joelteon/.dev/nixpkgs-dev/lib/customisation.nix:104:35, called from /Users/joelteon/.dev/nixpkgs-dev/pkgs/development/haskell-modules/default.nix:45:49:
while evaluating ‘makeOverridable’ at /Users/joelteon/.dev/nixpkgs-dev/lib/customisation.nix:56:24, called from /Users/joelteon/.dev/nixpkgs-dev/lib/customisation.nix:106:5:
anonymous function at /Users/joelteon/.dev/Haskell/webapp2/default.nix:3:1 called without required argument ‘stdenv’, at /Users/joelteon/.dev/nixpkgs-dev/lib/customisation.nix:58:12
```

With `default.nix` starting with this:

``` nix
{ mkDerivation, aeson, asn1-types, attoparsec, base, blaze-builder
, blaze-html, bytestring, conduit, data-default, directory
, esqueleto, fast-logger, file-embed, filepath, highlighter, hjsmin
, hspec, http-conduit, http-types, lens, lifted-base, markdown
, monad-control, monad-logger, MonadRandom, network, network-uri
, old-locale, path-pieces, pcre-light, persistent
, persistent-postgresql, persistent-template, process-extras
, resourcet, shakespeare, stdenv, system-filepath, template-haskell
, text, thyme, transformers, wai, wai-extra, wai-logger, warp, yaml
, yesod, yesod-auth, yesod-core, yesod-form, yesod-newsfeed
, yesod-pagination, yesod-static, yesod-test
}:
```

and using:

``` nix
let pkg = pkg_.overrideScope (self: super: {
  mkDerivation = expr: super.mkDerivation (expr // {
    enableLibraryProfiling = true;
  });
});
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6192
