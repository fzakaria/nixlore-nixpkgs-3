From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esqueleto does not compile
Date: Wed, 05 Oct 2016 16:32:39 +0000
Message-ID: <19247.c251727465@nixpkgs.nixlore.dev>
In-Reply-To: <19247@nixpkgs.nixlore.dev>
References: <19247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19247#issuecomment-251727465
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix ships a package that does not compile. That's a bug in Nix.

The situation is more complicated that you seem to realize. First of all, Nixpkgs ships the entire Hackage database, i.e. ~72,000 Haskell at the time of this writing. The vast majority of them do not compile, simply because the respective package authors released broken code or didn't update their packages to cope with modern compilers, etc. These broken builds are not "a bug in Nix". These are bugs in the packages we offer. Now, one could argue that we shouldn't distribute broken builds. I happen to totally agree, but the unfortunate truth is that we don't even know which builds work and which ones don't.

Case in point, `esqueletto` compiles just fine when you build it with older versions of the `persistent` library, like we do [when compiling git-annex](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-common.nix#L52-L54). So arguably this build is very useful for us and should not be removed! You, on the other hand, try to compile `esqueletto` in the context of LTS Haskell 7.x, which mandates `persistent` 2.6 or later, and in that environment the build is broken, indeed.

Generally speaking, you can _not_ assume that arbitrary Haskell packages compile in Nixpkgs. As I said, the situation is complicated, because Haskell library ecosystem is complicated. Nixpkgs gives you an accurate representation of that reality; it does not attempt to make things "just work". In case of `esqueletto` the responsibility for improving the situation rests firmly on the upstream package author, who has clearly abandoned this library. So now we need someone else to step up and take over maintenance. The Nix maintainers are not going to do that, but you, @vandenoever, just might?
