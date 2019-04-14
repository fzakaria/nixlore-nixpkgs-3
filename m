From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't remove channel with nix-channel
Date: Sun, 14 Apr 2019 18:07:38 +0000
Message-ID: <54313.c483031586@nixpkgs.nixlore.dev>
In-Reply-To: <54313@nixpkgs.nixlore.dev>
References: <54313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54313#issuecomment-483031586
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It came back =(

```sh
# non-root's channels
nix-channel --list
nixos https://nixos.org/channels/nixos-19.03
nixos-unstable https://nixos.org/channels/nixos-unstable

# seems good with my configuration
cat ~/.nix-channels
https://nixos.org/channels/nixos-19.03 nixos
https://nixos.org/channels/nixos-unstable nixos-unstable

# root's channels
sudo nix-channel --list
nixos https://nixos.org/channels/nixos-19.03

sudo nix-channel --remove unstable

nix-channel --remove unstable
error: opening '/home/pinage404/.nix-channels' for writing: Read-only file system

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172138.5c52b25283a (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(pinage404): `"nixos-18.09.2505.46d3867a08a, nixos-unstable-19.09pre174426.acbdaa569f4, unstable"`
 - channels(root): `"nixos-19.03.172138.5c52b25283a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

As you can see the `unstable` channel is come back in my non-root user

How can i remove it ?

I don't know what other informations i should provide

All [my NixOS configuration is here](https://gitlab.com/pinage404/nixos_config) and [my Home Manager configuration is here](https://gitlab.com/pinage404/dotfiles/tree/nixos/config/nixpkgs)
