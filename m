From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OSX: fixDarwinDylibNames should be part of stdenv builder
Date: Tue, 03 Jan 2017 20:47:36 +0000
Message-ID: <21624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21624
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin sometimes installs libraries relatively, that's [why we have a hook to fix that up](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh)

Is there a reason this shouldn't be the default - with a way to turn it off?

This way we can avoid issues like https://github.com/haskell/cabal/issues/4183, https://github.com/NixOS/nixpkgs/issues/21215 and https://github.com/NixOS/nixpkgs/issues/16357

cc @copumpkin @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21624
