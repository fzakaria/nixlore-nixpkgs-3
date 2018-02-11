From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gv: broken in that it segmentation faults on any document
Date: Sun, 11 Feb 2018 12:43:01 +0000
Message-ID: <34841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34841
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gv crashes with a segmentation fault immediately upon starting, before a window is visible.

This happens even with an empty dummy document (created using latex and pdf2ps). For ease of reproducibility, you can find it [here](https://www.speicherleck.de/iblech/stuff/empty.ps).

### Steps to reproduce

    $ nix-shell -p gv
    [nix-shell:~]$ gv empty.ps

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.16, NixOS, 18.03pre127724.03eef817274 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre127724.03eef817274"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34841
