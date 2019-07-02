From: "TabithaVF" <TabithaVF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plex can't utilize hardware acceleration
Date: Tue, 02 Jul 2019 04:28:40 +0000
Message-ID: <64098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64098
X-GitHub-Login: TabithaVF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While I have hardware that supports video processing acceleration, plex can't access it.

### Steps to reproduce
1) Have hardware that supports video acceleration (["Using Hardware-Accelerated Streaming--1. Check the system requirements"](https://support.plex.tv/articles/115002178853-using-hardware-accelerated-streaming/))
2) Try to enable "Use hardware acceleration when available" in Plex settings (["Using Hardware-Accelerated Streaming--2. Enable hardware acceleration"](https://support.plex.tv/articles/115002178853-using-hardware-accelerated-streaming/))


## Technical details

```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/zqabb6j60agkcqp5izyqm12gl5k7spcf-bash-interactive-4.4-p23-dev
copying path '/nix/store/zqabb6j60agkcqp5izyqm12gl5k7spcf-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.56, NixOS, 19.09.git.cc83a0d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


The solution to this issue may be the same as [adding hardware acceleration to dockerized Plex](https://forums.plex.tv/t/using-hardware-acceleration-in-docker/229702), possibly just linking /dev/ to the userenv, if that's possible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64098
