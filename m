From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-bin.passthru.updateScript fails with sandboxing disabled
Date: Sat, 02 Sep 2017 00:00:41 +0000
Message-ID: <28878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28878
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After removing grsecurity from all-packages.nix (#28876), the update process finally starts. Unfortunately, it fails again on missing pubring.kbx file.
```
$ nix-shell maintainers/scripts/update.nix --argstr maintainer garbas
these derivations will be built:
  /nix/store/3s8r2x0hhcy77fns8582aq7vddhy0pvi-update-firefox-beta-bin-unwrapped-56.0b5.drv
  /nix/store/ln0w36y7wm3rybw16ksim9l6zxsjhlaj-update-firefox-release-bin-unwrapped-55.0.3.drv
  /nix/store/zbm8w3zbgjw65fmsj6k214dvs7yym4nx-update-firefox-devedition-bin-unwrapped-56.0b5.drv
building path(s) ‘/nix/store/z6ghcdfz69kd0aks6ph4s2ckvcddm0kg-update-firefox-beta-bin-unwrapped-56.0b5’
building path(s) ‘/nix/store/fa47ia7k36hdj5zida11j8avp9ad8c3d-update-firefox-devedition-bin-unwrapped-56.0b5’
building path(s) ‘/nix/store/8588z1k0w863ikqvn46dkn8c1q1nn0nf-update-firefox-release-bin-unwrapped-55.0.3’

Going to be running update for following packages:
 - firefox-beta-bin-unwrapped-56.0b5
 - firefox-release-bin-unwrapped-55.0.3
 - firefox-devedition-bin-unwrapped-56.0b5
 - tp_smapi-0.42-4.9.46
 - tp_smapi-0.42-4.12.10
 - tp_smapi-0.42-4.9.46
 - tp_smapi-0.42-3.18.0
 - tp_smapi-0.42-3.18.0
 - tp_smapi-0.42-4.12.10
 - tp_smapi-0.42-4.12.10
 - tp_smapi-0.42-4.12.10
 - tp_smapi-0.42-4.12.2
 - tp_smapi-0.42-4.12.2
 - tp_smapi-0.42-4.11.2017.08.23

Press space to continue... 
Running update for:
 - firefox-beta-bin-unwrapped-56.0b5: ERROR       

--- SHOWING ERROR LOG FOR firefox-beta-bin-unwrapped-56.0b5 ----------------------

++++ pushd pkgs/applications/networking/browsers/firefox-bin
/media/OldRoot/home/jtojnar/projects/nixpkgs/pkgs/applications/networking/browsers/firefox-bin /media/OldRoot/home/jtojnar/projects/nixpkgs
+++++ mktemp -d
++++ HOME=/run/user/1000/tmp.RXczRy4HsE
++++ cat /nix/store/3bv14sgrx5wp39krx3pk5wcxi8anybv5-firefox.key
++++ gpg --import
key 61B7B526D98F0353:
24 signatures not checked due to missing keys
gpg: key 61B7B526D98F0353: "Mozilla Software Releases <release@mozilla.com>" not changed
gpg: Total number processed: 1
gpg:              unchanged: 1
+++++ mktemp
++++ tmpfile=/run/user/1000/tmp.ifwV0f5DE5
++++ url=http://archive.mozilla.org/pub/firefox/releases/
+++++ xidel -q http://archive.mozilla.org/pub/firefox/releases/ --extract //a
+++++ sed 's/.$//'
+++++ grep '^[0-9]'
+++++ sort --version-sort
+++++ grep -v funnelcake
+++++ grep -e 'b\([[:digit:]]\|[[:digit:]][[:digit:]]\)$'
+++++ tail -1
++++ version=56.0b8
++++ curl --silent -o /run/user/1000/tmp.RXczRy4HsE/shasums http://archive.mozilla.org/pub/firefox/releases/56.0b8/SHA512SUMS
++++ curl --silent -o /run/user/1000/tmp.RXczRy4HsE/shasums.asc http://archive.mozilla.org/pub/firefox/releases/56.0b8/SHA512SUMS.asc
++++ gpgv --keyring=/run/user/1000/tmp.RXczRy4HsE/.gnupg/pubring.kbx /run/user/1000/tmp.RXczRy4HsE/shasums.asc /run/user/1000/tmp.RXczRy4HsE/shasums
gpgv: keyblock resource '/run/user/1000/tmp.RXczRy4HsE/.gnupg/pubring.kbx': No such file or directory
gpgv: Signature made Thu 31 Aug 2017 22:28:50 UTC
gpgv:                using RSA key BBBEBDBB24C6F355
gpgv: Can't check signature: No public key

--- SHOWING ERROR LOG FOR firefox-beta-bin-unwrapped-56.0b5 ----------------------
```
## Technical details

* System: NixOS 18.03.git.7913ba8
* Nix version: 1.11.14
* Nixpkgs version: 86e6e8016d0f9280167745c19d394311be0f9002
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28878
