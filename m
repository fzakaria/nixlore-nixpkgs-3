From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImageWithNixDb fails when also using runAsRoot
Date: Fri, 09 Feb 2018 20:17:59 +0000
Message-ID: <34779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34779
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using `runAsRoot` with `buildImageWithNixDb` using a recent-enough nixpkgs checkout, it is failing with:
```
/nix/store/...-stdenv/setup: eval: line ____: syntax error near unexpected token `('
```
The exact line changes depending on the script built by `dockerTools`, which depends on what is added to `runAsRoot`.

### Steps to reproduce

Use cb6fc52f998f8f3106a1506c052cffae752e8b7c (or later up to today) and try producing an image using both `runAsRoot` and `buildImageWithNixDb`.

`repro.nix`
```nix
let
  hostPkgs = import <nixpkgs> {};
  pinnedPkgs = hostPkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs-channels";
    # First revision failing.
    #rev = "cb6fc52f998f8f3106a1506c052cffae752e8b7c";
    #sha256 = "0fv25qj85qn9rhrlh7kbgddjy99dh96jrdw0vk08l09g3qk0x8fi";
    # Last revision working.
    rev = "df589a438e01c06a6661cbd18bfe8f568d8b7f83";
    sha256 = "1y75nw9n2rjz925hd21bs91azaggm4ry2h886hnd0pjkrq07h8gg";
  };
  pkgs = import pinnedPkgs { config = {}; };
in
  with pkgs;
  dockerTools.buildImageWithNixDb {
    name = "nix";
    contents = [
      coreutils
      nix
    ];
    runAsRoot = ''
      #!${pkgs.stdenv.shell}
      echo "everything is working fine"
    '';
    config = {
      Env = [ "NIX_PAGER=cat" ];
    };
  }
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

Here they are, but should be irrelevant AFAIK since it's using a pinned nixpkgs checkout.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.15, NixOS, 17.09.git.c1d9aff (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2955.76614894f34"`
 - nixpkgs: `/etc/nixos/nixpkgs`
```
The issue, while being present from that commit onward, is possibly not *caused* by that commit. As far as I understand it from a shallow inspection, it seems to come from the way the scripts are ran with dockerTools, it is an `eval` of variables. Something spooky is possibly happening when the script is `????` into the qemu vm for use with `runAsRoot`. The failure, in some tests I did, comes also(?) from this line of comments:
```
        echo "Copying everything to /nix/store (will take a while)..."
```
It would be the parenthesis present in that line which is causing an issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34779
