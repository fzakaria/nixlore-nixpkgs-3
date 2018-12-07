From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel tries to recompile when building system from nix-shell
Date: Fri, 07 Dec 2018 20:10:38 +0000
Message-ID: <51681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51681
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building a recent nixpkgs version kernel with `nixos-rebuild`, `nix build`, and probably others, nix wants to recompile the kernel when we are currently in a `nix-shell`. 

This seems to be related to the fact that these two packages get added to the derivation of the kernel:
- `ncurses-6.1-20181027`
- `pkg-config-0.29.2`

[Full diff](https://gist.github.com/Synthetica9/c30cc08d3b997b02fd36f10e34f93027)

This doesn't happen for older kernel/nixpkgs combinations, specifically linux-4.14.76, nixpkgs rev 81f5c2698a8 (2018 Oct 17). 

cc @tilpner, who was also able to reproduce this on irc. 

### Steps to reproduce

Minimal failing example:

```sh
# Doesn't try to build kernel:
nixos-rebuild build

# Tries to rebuild kernel:
nix-shell -p [] --run "nixos-rebuild build"
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.85, NixOS, 19.03pre161818.776f084cf1b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre161797.c26dbef830a"`
 - channels(synthetica): `"nixos-19.03pre158246.6141939d6e0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51681
