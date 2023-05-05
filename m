From: "bayazidbh" <bayazidbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Fri, 05 May 2023 06:32:50 +0000
Message-ID: <30336.c1535777987@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-1535777987
X-GitHub-Login: bayazidbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the very least, I think a simple option of `with.flatpakPkg` and `with.snapPkg` (or maybe `services.flatpak.install = [];` if we go with existing options) to install the flatpak and snap apps declaratively would be convenient.

I don't think it should be that hard either -- for flatpak, you can do `flatpak list --app --columns=application` and check for app IDs that are present / not present, install the ones not present, and remove the ones not declared in the config file. Installing [specific version of flatpak apps](https://itsfoss.com/downgrade-flatpak-packages/) declaratively should be as easy as providing the commit version.

Snaps are probably more challenging, because of the specific orders they may ask for install / uninstall. A user may install firefox through snap (maybe for testing) and then remove it -- the unusued snap dependencies that came with firefox would need to be uninstalled but it has to be done in order, which is a bit more complex.

I'm mostly a home-manager user, but an option to declaratively install flatpak, snap, and maybe even AppImages would be very convenient and useful.
