From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breeze icons missing in digikam, qt5ct
Date: Thu, 30 Jan 2020 03:30:18 +0000
Message-ID: <78225.c580067643@nixpkgs.nixlore.dev>
In-Reply-To: <78225@nixpkgs.nixlore.dev>
References: <78225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78225#issuecomment-580067643
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How should nixpkgs users know to include ```$HOME/.nix-profile/share``` in ```XDG_DATA_DIRS```?

```XDG_DATA_DIRS``` isn't mentioned in [7. Environment Variables](https://nixos.org/nix/manual/#ch-env-variables), and it isn't configured automatically when ```/etc/profile.d/nix.sh``` sources ```/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh```.

A carefully reading of [2.6. Declarative Package Management](https://nixos.org/nixpkgs/manual/#sec-declarative-package-management) suggests writing ```packageOverides``` to create a ```myProfile``` derivation to fix up missing manual/info pages. I guess this would work for the missing icons too.

In the short term, maybe XDG_DATA_DIRS should be mentioned in one of these sections of the manuals. Am I overlooking a better mechanism?
