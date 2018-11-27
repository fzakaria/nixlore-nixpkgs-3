From: "cmhe" <cmhe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot run x86 binaries on x86_64 (Exec format error)
Date: Tue, 27 Nov 2018 07:33:17 +0000
Message-ID: <51097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51097
X-GitHub-Login: cmhe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I currently cannot execute any 32 bit Linux binaries on my 64 bit system and this breaks updates, since I have 32 bit support enabled in the nix options:

```
while setting up the build environment: executing '/nix/store/4qj9vzggfzsc34ci79ckaim5cjrwc6ns-bash-4.4-p23/bin/bash': Exec format error
builder for '/nix/store/hnr8gaipmzkrmbfzjzm21r46dw861m3y-libtxc_dxtn-1.0.1.drv' failed with exit code 1
building '/nix/store/bffa5kw5q1y7rsmh5yr7h04vyihhbsfv-main.conf.drv'...
cannot build derivation '/nix/store/3a7vkl1izryr1ak6cm6yydxrmqvhqqh5-mesa-drivers+txc-18.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s0f52h6icvd6ccf7xvw6zxd7yjwikhng-opengl-drivers-32bit.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3pamd9rd5pwv6l3wjz9ki42pss6fz5h1-etc-nixos.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1z8a8gcd01hm3spf9940rlpc0bj5nvmf-etc.drv': 1 dependencies couldn't be built
```

I remember that this worked about a week ago, so something has changed.

I am new to NixOS, so its possible that I have done something wrong. I used ArchLinux for about 9 years before that and now NixOS for just 3 months and its concepts are still foreign for me.

As a long term linux user (about 15 years) I do feel a bit out of place in NixOS. So I am not sure how to fix that myself.

### Steps to reproduce

Not sure. I have wine installed and support for 32 bit games enabled.

Then I normally do just 'nixos-rebuild switch --upgrade' to upgrade, and sometimes 'nix-channel --update'. I also regularly do 'nix-collect-garbage -d'.

No idea if that is reproducible or not.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.0-rc3, NixOS, 19.03pre159739.3ae0407d3c9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre159472.80738ed9dc0, nixpkgs-19.03pre160446.206a1c00bae"`
 - channels(ch): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51097
