From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Future of package updaters in Nixpkgs
Date: Mon, 19 Nov 2018 05:36:34 +0000
Message-ID: <50665.c439776956@nixpkgs.nixlore.dev>
In-Reply-To: <50665@nixpkgs.nixlore.dev>
References: <50665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50665#issuecomment-439776956
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME, Elementary and Deepin (@romildo) use `maintainers/scripts/update.nix`, since their package collection often needs to be updated in lockstep (packages need new glib, gtk, libdazzle, etc.) and simple upgrade is usually not possible outside of patch versions (new features require new libraries or backported patches need to be removed). I guess we could switch to nixpkgs-updater but we would need support for:

- updating only packages under a certain attribute path
- updating the file even if the build fails (the point of `update.nix` is to automate the tedious part of updating: finding out the latest version, changing the hashes, printing the changelog committing)
- obtaining changelogs (I have a hack that dumps gnome changelogs in `update.nix`, something cleaner would be nice)
- updating multiple lockstep packages in a single branch
- obtaining the list of versions from the vendor (we do not want to wait for Arch or someone to update)
- having a more convenient way to run it (e.g. `nix run nixpkgs-update -c nixpkgs-update --update gnome3`)
