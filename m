From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switching to 18.09 from 18.03 fails due to libpulseaudio-vanilla: value is a boolean while a set was expected
Date: Sun, 07 Oct 2018 12:30:43 +0000
Message-ID: <48001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48001
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I tried updating to 18.09 today but am getting an error I've already faced before in unstable. `libpulseaudio-vanilla` causes my rebuilds to fail.
<pre>
error: value is a boolean while a set was expected, at /nix/store/lvf6km9s250chla9q6dghrrdxgp9va3q-nixos-18.09/nixos/pkgs/top-level/all-packages.nix:13207:27
</pre>

I've tried to verify and repair the file that's causing the error, because I haven't read of this error before anywhere, but it didn't help. You can find the part that's causing the problem below.
<pre>
sudo nix-channel --update
sudo nix-store --verify-path /nix/store/lvf6km9s250chla9q6dghrrdxgp9va3q-nixos-18.09/nixos/pkgs/top-level/all-packages.nix
sudo nix-store --repair-path /nix/store/lvf6km9s250chla9q6dghrrdxgp9va3q-nixos-18.09/nixos/pkgs/top-level/all-packages.nix

</pre>

### Steps to reproduce
`sudo nix-channel --add https://nixos.org/channels/nixos-18.09 nixos`
`sudo nixos-rebuild switch --upgrade`

## Technical details
`vim /nix/store/hjxv5rlwmzxdgmnhsnnb5bcc1nln7pvr-nixos-18.09.783.299814b385d/nixos/pkgs/top-level/all-packages.nix +13207`
<pre>
  # libpulse implementations
  libpulseaudio-vanilla = pulseaudio.override {
    libOnly = true;
    inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa;
  };
</pre>

<pre>
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.71, NixOS, 18.03.133245.d16a7abceb7 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09, nixos-unstable-19.03pre154487.0a7e258012b"`
 - channels(val): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
</pre>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48001
