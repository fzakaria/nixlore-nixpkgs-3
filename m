From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 06:14:20 +0000
Message-ID: <9682.c332096971@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332096971
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what I want is to have a package's `default.nix` provide one explicit version. This is practically current behavior, I just don't like the current naming scheme.

The real *change* I want, is for a derivation to be able to specify a range of compatible versions, or even just one specific version for any given dependency.

> nix doesn't know what hash this corresponds to, nor where to get it.

Nix currently knows what hash a package name corresponds to, because it is constrained to the one package that is defined by the channel it is using.

* What I want is to let a channel have several derivations for a package, each with its own version.
    * This is current behavior.
* I then want my derivation to depend on a specific package name and version.
    * Since versions are currently put into some package names, *this is current behavior*, though it would be cleaner to just use separate names.
* I then want my derivation to pattern match a range of versions.
    * This is *not* current behavior.
    * The current channel will provide a package with the greatest version number matched by the range provided that it has defined.

What am I missing?
