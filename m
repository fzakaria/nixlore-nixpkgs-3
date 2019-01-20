From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nondeterministic behaviour of nixos containers
Date: Sun, 20 Jan 2019 23:14:43 +0000
Message-ID: <54389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54389
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

when using multiple nixos-containers with private networks and forwarded ports from host to container on the same host, the ports are not forwarded deterministically to the container, as they start simultaneously and cause some kind of race condition in iptables.
I've put together a small example as [nixops configuration file](https://hastebin.com/upoxexicek.nix)
which can easily be run on any 18.09-stable nixos host.

### Steps to reproduce

* download configuration file as `conf.nix`
* `nixops create -d determinism conf.nix`
* `nixops deploy -d determinism`
* wait for it
* `nixops ssh -d determinism server`
* `iptables -t nat -S`
* You should see ports `8001` `8002` and `8003` forwarded to three different nixos containers, but you usually don't.
* ??????
* non-profit

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03pre166887.db8e3654e2c (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09.1922.97e0d53d669, nixos-unstable-19.03pre166449.be445a9074f, nixpkgs-19.03pre166887.db8e3654e2c"`
 - channels(nek0): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54389
