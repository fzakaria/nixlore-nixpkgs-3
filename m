From: "backuitist" <backuitist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fish vendor initialization scripts not taken into account
Date: Sat, 02 Dec 2017 14:14:09 +0000
Message-ID: <32252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32252
X-GitHub-Login: backuitist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing `fzf` the fzf function (fzf_key_bindings) becomes available (it can be found through `$fish_function_path`) but it is not automatically called, as per `/run/current-system/sw/share/fish/vendor_conf.d`.

### Steps to reproduce

1. Enable fish (by default vendor init scripts are activated)
2. Install `fzf`
3. Open a new fish shell, hit `Ctrl+r`, nothing happen
4. Execute `fzf_key_bindings`
5. Hit `Ctrl+r` the history should show up in fzf

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.65, NixOS, 17.09.2182.7f6f0c49f0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(bruno): `"nixos-18.03pre120728.9ce33dd8fb"`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32252
