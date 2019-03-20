From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tomb doesn't work with bash shell
Date: Wed, 20 Mar 2019 20:41:27 +0000
Message-ID: <57986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57986
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`tomb` doesn't work under `bash` shell but it does with `zsh` andI don't understand the cause of it. I was working on #57946 when I encountered this.

### Steps to reproduce
1. Start a bash sell with `nix-shell --pure -p tomb zsh` or `env -i bash --noprofile --norc`
2. Run `tomb -h`, it returns:
```
tomb [E] Missing required dependency pinentry.  Please install it.

```
3. Start a `zsh` shell in the same `nix-shell`
4. `tomb -h` now correctly return it's usage

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.28, NixOS, 18.09.2360.8751edf7b84 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2360.8751edf7b84, nixos-hardware, nixpkgs-unstable-19.03pre169106.1a88aa9e0cd"`
 - channels(bricewge): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57986
