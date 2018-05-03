From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Thu, 03 May 2018 13:33:58 +0000
Message-ID: <39646.c386296973@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-386296973
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are other considerations than just build times. The sheer number of `.drv` files and store paths we'd create if every single component of a Cabal file lived in its own derivation takes quite a toll on the file system. That may or may not be a serious problem, I don't know, but it certainly feels like a good idea to take that issue seriously. When haskell-ng was originally implemented, we *had* a setup where builds used a `ghcWithPackages`derivation to set up their build environment, and ended up not using that approach because it *was* expensive.

Another consideration is the clarity of the error messages. Past experience has taught us that it's very important that users have a reasonable chance to tell which part of a build has failed and why -- even if they are not Nix experts. If they can't do that, then they'll either stop using Nix or they'll open lots of Github tickets that keep us occupied. This means that a `Setup.hs` build for `foo` should be labelled `foo-setup` (or something like that), because otherwise someone looking at a log of a failed build will have no clue at all what is going on. So chances for large-scale caching may exist in theory, but it's not clear to me whether practical considerations will allow us to realize them.

Last but not least, current `Cabal` maintainers don't give a damn about `Setup.hs`. Their POV is that people should use `cabal-install` to compile packages, and they'll continue to push features into the `cabal` utility that you don't get in a `Setup.hs` build. Personally, I've considered trying to make that move for quite a while, i.e. it should be possible to use the generic-builder with both `Setup.hs` (to bootstrap `cabal`) and `cabal` as a build driver.
