From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Very slow evaluation and huge RAM usage with many nixos-containers
Date: Wed, 31 Jul 2019 20:22:30 +0000
Message-ID: <65690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65690
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Evaluation is very slow and uses huge amounts of RAM when having many nixos-containers.

| Number of containers | GB RAM used | time needed for build |
|----------------------|-------------|-----------------------|
| 10 | 7 | 5m19.569s |
| 20 | 9 | 4m42.692s |
| 50 | 15 | 6m10.281s |
| 60 | 17 | 5m55.762s |
| 80 | 20 | 7m3.104s |
| 100 | 24 | 7m30.186s |
| 100 | 60 | 38m8.577s |
| 200 | 85 | 218m30.125s |

This is real world data, not very scientific since i did not changed anything of the config in the first runs, so when 10 container configs are build, they don't have to be build again for 20. The last 2 values are with master and probably changes to the config.

You get the idea. If it helps to get pure evaluation time, i can do that.

I think i read somewhere that nixpkgs is evaluated for every single container even tho it's the same and actually can't be changed to a different channel. That problem might be related.

What can be done to speed it up and use less RAM? Are there related issues open?

**To Reproduce**

Here is the configuration: https://gist.github.com/davidak/7d099b7ad4b23f144e4e8fed07e0d4f6

I can simplify it to a single file if it helps!

**Expected behavior**

Build should be faster, especially when the containers are idendical except the name!

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.62, NixOS, 19.03.173202.31d476b8797 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173202.31d476b8797, nixos-hardware, nixos-unstable-19.09pre186857.239fffc90d7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

For the last 100 and 200, i used master with this patch: https://github.com/NixOS/nixpkgs/pull/65661

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: containers
```

cc @edolstra @arianvp @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65690
