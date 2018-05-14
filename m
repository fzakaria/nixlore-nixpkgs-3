From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker exposes containers' ports to the world despite firewall module being enabled
Date: Mon, 14 May 2018 15:51:50 +0000
Message-ID: <40507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40507
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Docker has its own iptables chain and somehow¹ bypasses NixOS firewall, the firewall, which I thought would safeguard this from me. This is very dangerous when you have passwordless development containers running.

It seems [that](https://fralef.me/docker-and-iptables.html) `virtualisation.docker.extraOptions = "--iptables=false";` mitigates this, so perhaps it is possible to make the firewall module add a `docker.extraOptions`?

1 — I didn't try understanding why, but I want to start the discussion.

### Steps to reproduce

Start docker and, say, a postgres container with (warning: docker-compose syntax ahead) `ports: ["5432:5432"]`, enable firewall and observe an open 5432 port from another machine. 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.132304.45cd6090d9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(s): `"unstable-18.03pre130932.cc4677c36ee"`
 - channels(root): `"nixos-18.03.132304.45cd6090d9a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40507
