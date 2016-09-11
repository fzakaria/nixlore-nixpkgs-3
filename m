From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5 impurities break some apps, reporting symbol lookup errors
Date: Sun, 11 Sep 2016 19:02:08 +0000
Message-ID: <17448.c246197556@nixpkgs.nixlore.dev>
In-Reply-To: <17448@nixpkgs.nixlore.dev>
References: <17448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17448#issuecomment-246197556
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**"Solution"**: get rid of (older/incompatible) `~/.nix-profile/lib/libQt5*`. That may not be very easy, as KDE apps unfortunately (still) propagate it into the profile.

Hmm, it would be nice if we had an "installation mode" that doesn't create such interferences/plugs/etc. I've come to rely on such behavior with nix.

Do you think it's really needed for KDE stuff to have (so many) `propagatedUserEnvPackages`? Perhaps just adding most of them to the wrapper would be enough? It seems like (most of) https://github.com/NixOS/nixpkgs/issues/15498 all over again.
