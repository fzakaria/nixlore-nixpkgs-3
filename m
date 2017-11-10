From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Printing via hplip fails because cupsext can't be found
Date: Fri, 10 Nov 2017 17:30:06 +0000
Message-ID: <31489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31489
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Every time I try to print something it fails and I see the following error message in my journal:
```
cupsd[19016]: : ERROR: Error importing HPLIP modules:20913 No module named cupsext
```
This looks related to https://github.com/NixOS/nixpkgs/issues/21084.

I'm using the following printer:
```
Driver: HP LaserJet 700 color MFP M775 Postscript (recommended) (color, 2-sided printing)
Connection: dnssd://HP%20LaserJet%20700%20color%20MFP%20M775%20%5B3121DA%5D._ipp._tcp.local/?uuid=6bbc56fd-a278-11e4-b8cb-d1c7746da18e
```
And this is my NixOS printing setup:
```nix
{
  services = {
    printing = {
      enable = true;
      drivers = [ pkgs.hplip ];
    };
    avahi = {
      enable = true;
    };
  };
}
```
### Steps to reproduce

Print something like a test page and observe that nothing is being printed and an error message is logged to the journal.

## Technical details

* System:
```
$ nixos-version 
17.09pre-git (Hummingbird)
```
* Nix version:
```
$ nix-env --version
nix-env (Nix) 1.11.15
```
* Nixpkgs version:
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion  
"17.09pre-git"
```
I'm using nixpkgs at 1a6a7b0f33f0789734c10643da3396f12953b58d.

* Sandboxing enabled:
```
$ grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = false
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31489
