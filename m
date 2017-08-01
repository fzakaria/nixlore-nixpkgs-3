From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowman: init at 2017-07-22
Date: Tue, 01 Aug 2017 00:42:32 +0000
Message-ID: <27641.c319235606@nixpkgs.nixlore.dev>
In-Reply-To: <27641@nixpkgs.nixlore.dev>
References: <27641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27641#issuecomment-319235606
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how to include these (cc #27604)

Awesome!

Basically you have a `withTests :: AttrsOf Derivation -> Derivation -> Derivation` which takes an attrset of tests (name to derivation to run) and the actual derivation and outputs a derivation that depends on all tests to build.
If you do something like

```nix
{ pkgs, lib … }:
let
  # stub, FIXME(Profpatsch)
  withTests = flip lib.const;

  snowman = …;

  tests = {
    snowman-testsuite = pkgs.callPackage ./tests.nix { inherit snowman; };
  };

in withTests tests snowman
```

I will pick it up once the tests get merged.
