From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5 impurities break some apps, reporting symbol lookup errors
Date: Sun, 11 Sep 2016 19:49:21 +0000
Message-ID: <17448.c246200371@nixpkgs.nixlore.dev>
In-Reply-To: <17448@nixpkgs.nixlore.dev>
References: <17448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17448#issuecomment-246200371
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> get rid of (older/incompatible) ~/.nix-profile/lib/libQt5*. That may not be very easy, as KDE apps unfortunately (still) propagate it into the profile.

As far as I know, there are no KDE 5 applications that still do this; however, every Qt 5 application is sensitive to garbage left-over from the older, ill-behaved packages.

> Hmm, it would be nice if we had an "installation mode" that doesn't create such interferences/plugs/etc. I've come to rely on such behavior with nix.

Unfortunately, the Nix philosophy is fundamentally incompatible with desktop software.

> Do you think it's really needed for KDE stuff to have (so many) propagatedUserEnvPackages? Perhaps just adding most of them to the wrapper would be enough? It seems like (most of) #15498 all over again.

The only things that still get propagated are service definitions, e.g. for D-Bus, and there's no way around that.

Again, _as far as I know_ there are no applications currently in Nixpkgs which propagate junk into the user environment. If you can provide counterexamples to this claim, I will happily remove them.
