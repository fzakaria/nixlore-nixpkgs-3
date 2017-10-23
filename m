From: "doublehp" <doublehp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -i firefox provides invalid download link for SDK
Date: Mon, 23 Oct 2017 18:57:54 +0000
Message-ID: <30735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30735
X-GitHub-Login: doublehp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving this bug to NixOS/nixpkgs from NixOS/nix https://github.com/NixOS/nix/issues/1628

I am NIX beginner.

My aim: update Firefox.

What I typed:
```
bash <(curl https://nixos.org/nix/install)
. /home/dhp/.nix-profile/etc/profile.d/nix.sh
nix-env -i firefox
```
Result:
```
Unfortunately, we cannot download file jdk-8u144-linux-x64.tar.gz automatically.
Please go to http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 jdk-8u144-linux-x64.tar.gz
or
  nix-prefetch-url --type sha256 file:///path/to/jdk-8u144-linux-x64.tar.gz
```
I hate this problem, but, I know Oracle is very boring about direct download, and nobody ever could workaround this legal issue (especially, I also have it in Gentoo). So, let's hope my old version of Firefox still functions, let's hope that on fresh install it's possible to either use an other browser to download the file, or have a light Firefox to download this dep. => needing a browser to install a browser can quickly become an egg-chicken issue.

The big issue I have met here is that, as of today, october 23rd 2017, the given link to oracle website only offers me SDK 151 and 152; what means, if I download them ... nix-store won't be able to put the file where it's expected, and the dep will remain unsatisfied.

Several solutions:
- find a way to provide a link that would directly point to the good SDK version
- tell if any recent version will do (otherwise, I will assume that non matching number will break the dep, and, I will assume that version 151 will NOT satisfy the need for jdk-8u144-linux-x64.tar.gz
- can't find any other alternative for this issue :/

## Technical details
```
$ lsb_release -a
LSB Version:    n/a
Distributor ID: Gentoo
Description:    Gentoo Base System release 2.2
Release:        2.2
Codename:       n/a

$ nix-env --version
nix-env (Nix) 1.11.15
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

error: getting status of â/home/dhp/firefoxâ: No such file or directory

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

returned error 2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30735
