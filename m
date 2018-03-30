From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-unwrapped is wrapped?
Date: Fri, 30 Mar 2018 21:18:32 +0000
Message-ID: <38027.c377625559@nixpkgs.nixlore.dev>
In-Reply-To: <38027@nixpkgs.nixlore.dev>
References: <38027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38027#issuecomment-377625559
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@castilma That's a different issue - once that is resolved, there will _still_ be the wrapper, but it wont apply undesirable flags _outside_ of `nix-build`/`nix-shell`.

You could put something like this in a `shell.nix`:
```nix
let pkgs = import <nixpkgs> {};
in pkgs.stdenv.override {
  cc = gcc-unwrapped;
}
```
That will get you a completely unwrapped `gcc`. If you just want to disable the hardenings, something like this would do:
```
let
  pkgs = import <nixpkgs> {};
in pkgs.stdenv.mkDerivation {
  name = "shell-env";
}
```
> my issue is, that this is unexpected behaviour.

Not entirely, though I can see why it would be confusing (and there could probably be an improvement here): `nix-shell` is primarily concerned with dropping you into a shell capable of building a given package, precisely as `nix-build` would build it. For example, if I do `$ nix-shell -E '(import <nixpkgs> {}).hello'` that would give me a shell with all of the build dependencies on `$PATH` and such, just as they would be when building the `hello` package via `nix-build`. When you use `nix-shell`'s `-p` option, the packages you list are treated as build inputs to a dummy derivation, which in turn uses the default `stdenv` (which itself makes use of the wrapped `gcc`). When you specify `-p gcc-unwrapped`, you'll have both `gcc` (wrapped) and `gcc-unwrapped` on your `$PATH`.

We could consider adding another flag to specify which stdenv to use, so something along the lines of `$ nix-shell --stdenv 'stdenv.override { cc = gcc-unwrapped; /* or whatever */ }' -p gcc` could work, but that would be a separate issue.
