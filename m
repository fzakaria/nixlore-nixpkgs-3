From: "mbertolutti" <mbertolutti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Arrow keys don't work in konsole, yakuake
Date: Sat, 11 Nov 2017 01:28:55 +0000
Message-ID: <29951.c343629076@nixpkgs.nixlore.dev>
In-Reply-To: <29951@nixpkgs.nixlore.dev>
References: <29951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29951#issuecomment-343629076
X-GitHub-Login: mbertolutti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The navigation keys are not working because konsole can't find the data file for the [default keyboard translator](https://github.com/KDE/konsole/blob/d507d3381e52b16507a81e679119429f92a95a12/src/KeyboardTranslatorManager.cpp#L200).

As a temporary workaround, I manually placed [default.keytab](https://github.com/KDE/konsole/blob/master/data/keyboard-layouts/default.keytab) in my home directory under `.kde/share/apps/konsole/`.

For a real fix, konsole would need to look at the correct path in the nix store. Right now it relies on `QStandardPaths::GenericDataLocation`. Maybe this should include `/nix/store/<application>/share`?
