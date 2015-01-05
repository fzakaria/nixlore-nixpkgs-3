From: "lfont" <lfont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: all-packages.nix has an invalid kde declaration. Broke nix-env -qa.
Date: Mon, 05 Jan 2015 13:18:22 +0000
Message-ID: <5589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5589
X-GitHub-Login: lfont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ubuntu 14.04
Nix 1.8
nixpkgs-unstable (14.12 seems to have the same issue).

`nix-env -qa`
_error: attribute ‘rekonq’ missing, at "/nix/store/i99ncvcy3p4awz7b0m35gcknkizzrpag-nixpkgs-15.05pre55083.597373b/nixpkgs/pkgs/top-level/all-packages.nix":12861:15_

The problem is that rekonq is not found in kde4.

I can get `nix-env -qa` to work by explicitly use kde414 (I almost be sure that this is not the good way of doing it but I'm new to nix):
`rekonqWrapper = wrapFirefox {
  browser = kde414.rekonq; browserName = "rekonq"; desktopName = "Rekonq";
};`

Now I can list some packages but all kde packages are missing.
`nix-env -qa 'kde.*'`
_error: selector 'kde._' matches no derivations*

The definition of kde4 in all-packages.nix does not work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5589
