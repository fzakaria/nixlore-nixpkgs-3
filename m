From: "garry-cairns" <garry-cairns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Peek potentially missing some dependencies
Date: Tue, 01 May 2018 21:00:11 +0000
Message-ID: <39832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39832
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing the `peek` screen recorder on 18.03 results in a `peek` installation that doesn't work properly. When recording to a gif, the gif created is not a valid gif and can't be opened as a gif.

### Steps to reproduce

Install `nix-env -i peek` on a clean 18.03 NixOS and try to record a gif. It will not be a valid gif.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03.132021.c0c5571ec1a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(Garry): `"nixos-18.03-18.03.131954.2569e482904"`
 - channels(root): `"nixos-18.03, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

## Potential fix

I was able to get peek working from a `nix-shell` with the following `default.nix`:

    { }:

    let
    pkgs = import <nixpkgs> { };
    in
    pkgs.stdenv.mkDerivation {
        name = "peek_screen_recorder";
        src = ./.;
        buildInputs = [
        pkgs.ffmpeg
        pkgs.glib
        pkgs.gst_all_1.gst-plugins-good
        pkgs.gst_all_1.gst-plugins-ugly
        pkgs.keybinder
        pkgs.peek
        ];
    }

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39832
