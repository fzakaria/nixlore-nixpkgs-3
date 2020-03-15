From: "ivantomac" <ivantomac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-store --import runs out of memory
Date: Sun, 15 Mar 2020 10:39:12 +0000
Message-ID: <82645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82645
X-GitHub-Login: ivantomac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have a number of computers in the network, most have between 8 and 16GB RAM. I have the same NixOS setup on all of them, or try to, and usually download/install packages on one, then copy them across to the other ones.

I was finding `nix-copy-closure` to be slow and as of late would occasionally run out of memory on some paths. So I switched to `nix-store --export`.

Well the export goes ok, specifically `nix-store --export $(nix-store -qR /run/current-system)`. The resulting closure is about 73GB in size.
When I try to import it on a 8 core/16 thread Ryzen with 16GB RAM, it runs out of memory. Current workaround is to run `nix-copy-closure` to copy the remaining missing paths.

**To Reproduce**
Steps to reproduce the behavior:
1. On the source machine I run:
`nix-store --export $(nix-store -qR /run/current-system) > system.closure`
2. And then on the target machine:
`nix-store --import < system.closure`

**Expected behavior**
I expect the closure to be imported without any errors.

**Actual behavior**
```
$ nix-store --import < system.closure 
error: out of memory
```
**Metadata**
Result of running `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.6, NixOS, 20.09pre214876.57f2ea5ca13 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre214876.57f2ea5ca13"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82645
