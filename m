From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xhtml package still clash with that shipped with GHC 7.8.4
Date: Wed, 28 Jan 2015 11:40:11 +0000
Message-ID: <6012.c71820744@nixpkgs.nixlore.dev>
In-Reply-To: <6012@nixpkgs.nixlore.dev>
References: <6012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6012#issuecomment-71820744
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier, thank you very much for the detailed bug report. I appreciate the effort you've put into clarifying the issue. I have a couple of comments in no particular order:
- The fact that `haskell-defaults.nix` is lacking a `xhtml = null` override is a bug. `xhtml` is a core library in GHC 7.8.4 just like `base` is, and it's a mistake to try and build the exact same version as a user and try to make builds use that one instead of the one that comes with the compiler.
- Generally speaking, the `haskellPackages` set is slightly unmaintained. I wouldn't say it's dead, but it's smelling funny, IMHO, and you should probably switch to `haskellngPackages` instead, which doesn't have this problem.
- I have no idea what @slyfox means by calling `xhtml` a "private library". According to `ghc-pkg describe xhtml`, it's by no means private: it's a core library everyone is free to use. As such, he's doing his users no favor by inventing directory trickery that allows them to install another version of `xhtml`, because they'll end up with broken binaries if they ever pick a combination of packages that links both the core and non-core variant of `xhtml` at the same time.
- GHC's `lib` directory is not a "private" directory. No collision occur when you install different versions of the same library into that place. Collisions occur only if you try to install the exact same library twice -- and this is a good thing, because an installation that provides two competing copies of the same library is inherently broken.

I hope this helps.
