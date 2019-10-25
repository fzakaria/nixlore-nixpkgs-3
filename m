From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin should support darwin
Date: Fri, 25 Oct 2019 04:32:27 +0000
Message-ID: <71689.c546196551@nixpkgs.nixlore.dev>
In-Reply-To: <71689@nixpkgs.nixlore.dev>
References: <71689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71689#issuecomment-546196551
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They all use the firefox wrapper @jonringer @cwiggs, which is why they point to the same expression and probably have the same derivation name.

In all-packages.nix `firefox-devedition-bin` is `res.wrapFirefox firefox-devedition-bin-unwrapped` and `firefox-devedition-bin-unwrapped`, which `callPackage` `../applications/networking/browsers/firefox-bin`.

So the expression is 
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox-bin/default.nix.

and overriding some parameters to make it devedition.

Looking here, it doesn't support darwin
* https://github.com/NixOS/nixpkgs/blob/98d182885195c4adec079a006eee092958c77f30/pkgs/applications/networking/browsers/firefox-bin/default.nix#L60

The expression would need a bit of changes to have this.
