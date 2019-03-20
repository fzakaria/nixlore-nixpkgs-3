From: "canndrew" <canndrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impossible to write a derivation for a stack application
Date: Wed, 20 Mar 2019 05:20:13 +0000
Message-ID: <57942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57942
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a haskell application that uses stack as its build system. Building this application is as simple as it gets - just `cd` into the source directory and `stack build`. It doesn't seem possible to write a Nix package for this application.

Using `buildStackProject` fails due to #32005, ie. it can't find `/etc/protocol` inside the nix build sandbox. If try to just `stdenv.mkDerivation` with `buildPhase = "mkdir $TMP/build; stack build --stack-root=$TMP/build` it fails the same way. Adding the `iana-etc` package which supplies `/etc/protocols` to my package's `buildInputs` doesn't fix the problem unless I also use libredirect to direct `open` calls to `/etc/protocols` to the correct location. After that though stack is still unable to download the files it needs, this time due to DNS resolution not working.  I gather this is by design since Nix derivations aren't supposed to download arbitrary files off the internet without specifying a content hash, so at this point I abandoned the idea of calling `stack` directly.

I then discovered `stack2nix` which supposedly generates a nix package from a stack.yaml. It works, except that the `default.nix` it generates is 49194 lines long and seems to include build instructions for every haskell package in existence, so I can't really include it in nixpkgs. I also tried `stack2cabal` thinking I could make a package that converts the application's build system to cabal and builds from there, but the package for `stack2cabal` is broken and won't install.

At this point I'm out of ideas. I'm surprised that this is so difficult given that Nix and stack have such a large intersection of users and that stack even has some built-in support for Nix. At any rate, I think it should be considered a bug that there's no simple way to do this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57942
