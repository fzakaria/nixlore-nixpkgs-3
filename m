From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i fails due to "unsupported builtin function 'buildenv'"
Date: Thu, 21 Jun 2018 07:59:21 +0000
Message-ID: <42319.c399011653@nixpkgs.nixlore.dev>
In-Reply-To: <42319@nixpkgs.nixlore.dev>
References: <42319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42319#issuecomment-399011653
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this related or not. `nix-env` also failed on my system but I've got different message.

~~~~
[wizzup@ ~]$ nix-env -qa | grep -i hello
error: attribute 'callPackage' missing, at /nix/store/d2nk7k1rr1rv5ai9hwzssvy6gkxsknmn-nixos/nixos/pkgs/applications/altcoins/default.nix:76:11

[wizzup@ ~]$ nix-env -i hello
error: attribute 'callPackage' missing, at /nix/store/d2nk7k1rr1rv5ai9hwzssvy6gkxsknmn-nixos/nixos/pkgs/applications/altcoins/default.nix:76:11

[wizzup@ ~]$ nix-channel --list

[wizzup@ ~]$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable

[wizzup@ ~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.09pre-git (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos"`
 - channels(wizzup): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

~~~~
