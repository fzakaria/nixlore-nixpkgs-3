From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wineStaging cannot be evaluated because samba is marked as insecure
Date: Thu, 05 Oct 2017 11:06:45 +0000
Message-ID: <30123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30123
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems samba have been marked as insecure:
```
$ nix-shell -p samba3_light
error: Package ‘samba-3.6.25’ in /nix/store/x9srh5jbx7s8qyg6a7f5r1rckxph9qhb-nixos-18.03pre117013.aebdc892d6/nixos/pkgs/servers/samba/3.x.nix:92 is marked as insecure, refusing to evaluate.


Known issues:

 - Numerous CVEs and no patches from upstream for 3.x since 2014.

You can install it anyway by whitelisting this package, using the
following methods:

a) for `nixos-rebuild` you can add ‘samba-3.6.25’ to
   `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
   like so:

     {
       nixpkgs.config.permittedInsecurePackages = [
         "samba-3.6.25"
       ];
     }

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
‘samba-3.6.25’ to `permittedInsecurePackages` in
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "samba-3.6.25"
       ];
     }


(use ‘--show-trace’ to show detailed location information)

```
And `wineStaging`'s `netApiSupport` needs it:
https://github.com/NixOS/nixpkgs/blob/0eb0a404e535d8397635dbc3cf44982558a60f01/pkgs/misc/emulators/wine/base.nix#L37

So `wineStaging` cannot be evaluate on hydra, because its dependency, samba, is marked as insecure.

It's inconvenience that users need to build `wineStaging` themselves since its takes long time to build.

### Steps to reproduce

`nix-shell -p wineStaging`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`18.03pre116572.9824ca6975`
* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.15`
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`18.03pre117013.aebdc892d6`
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
`build-use-sandbox = true`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30123
