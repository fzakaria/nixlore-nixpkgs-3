From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.nixosTests doesn't make sense
Date: Thu, 14 Feb 2019 20:44:29 +0000
Message-ID: <50301.c463788026@nixpkgs.nixlore.dev>
In-Reply-To: <50301@nixpkgs.nixlore.dev>
References: <50301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50301#issuecomment-463788026
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I totally agree with you that Nixpkgs shouldn't need to import NixOS at all. But it's all we have until something like https://github.com/NixOS/nixpkgs/pull/36842 lands, to be able to have at least a way to link from packages to *some* tests that show they're non-broken.

The end-goal of `passthru.tests` is to have ofborg automatically run them, and using strings for doing that would be a complete non-starter: `passthru.tests` is defined as a set of derivations that have as semantics that the test passes iff the derivation builds. These semantics are unrelated to `nixosTests` and I'm pretty sure we definitely do not want these to be replaced by a list of strings that need to be imported instead, among other things because we may want to say “to test `gcc`, I want to build `coreutils`, `firefox` and `emacs`” (to check a wide range of hacks that may not be supported by more recent gcc). We wouldn't want to give string paths to these derivations, would we? Some derivations don't even have files for themselves but a file that only defines a function that's later called in `all-packages.nix`.

(Note: you can see an example of `passthru.tests` being used without `nixosTests` in pkgs/development/tools/build-managers/bazel/default.nix)

And then `nixosTests` comes into play, because we just don't have any better way of specifying integration tests for packages for the time being: we need a way to propagate the few tests we actually have to nixpkgs so that they're automatically run by the `passthru.tests` infrastructure.

Also, BTW, your example doesn't tie Nixpkgs less to NixOS: nix is a lazy language, and a string that refers to a path is not particularly less bad that an import of that path, so long as the import is not used… and if it's used, then the string would have been imported anyway, so it's just as much of an import.

TL;DR: I totally agree we shouldn't need to import nixos into nixpkgs, but it's the least bad option we've got to be able to automatically run tests for the time being.
