From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenVPN - unnecessary patch
Date: Tue, 11 Apr 2017 06:39:01 +0000
Message-ID: <24817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24817
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Been using OpenVPN for ages and also a regular in #openvpn on freenode. With current implementation on NixOS I have the issue that when I mount a CIFS share over the VPN, systemd will - when powering off - first cut the OpenVPN connection and then try to umount it. Because the connection is already severed, it will have a 180 (+) second timeout during which it waits for a reply from the mounted share.

Anway, I asked in #openvpn about it and one of the OPs (dazo, Fedora maintainer) told this:

> dazo  I[...] this patch: https://github.com/NixOS/nixpkgs/blob/277e7119be926b4fcdf4e73654490caaf350b3e1/pkgs/tools/networking/openvpn/systemd-notify.patch   ... is completely unnecessary with openvpn v2.4.0 (and even more so in v2.4.1 which have even more systemd improvements)
> 17:44:17        dazo  in fact, it may actually make things a bit worse, as it makes OpenVPN tell systemd "I'm okay" ... and then a few lines down, it's an error check - where v2.4 actually tells systemd FAILURE!

So it seems that patch should be removed for 2.4 while it was good for 2.3.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.09pre105258.01a8de97eb (Hummingbird)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.8

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.09pre105258.01a8de97eb"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24817
