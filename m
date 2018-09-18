From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloning from gogs over SSH complains about a missing store path
Date: Tue, 18 Sep 2018 21:03:03 +0000
Message-ID: <46867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46867
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to clone from a NixOS-hosted Gogs repository on my Arch Linux machine.

```
~/u/devel> gcl gogs@gogs.redacted:redacted/redacted.git
Cloning into 'redacted'...
bash: /nix/store/vksmqbsn9ari5dmppk549gsyznsry92i-gogs-0.11.29-bin/bin/gogs: No such file or directory
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```

### Steps to reproduce

I'm not sure. I have 

```
    gogs = rec {
      enable = true;
      domain = "gogs.redacted";
      rootUrl = "http://${domain}/";
    };
```
in my `configuration.nix` and Gogs has been updated since I first installed it. The store path has changed to `/nix/store/frhrhqh27hbv3br2ld612w8nafgvhrv4-gogs-0.11.53-bin/`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.66, NixOS, 18.09beta302.9fa6a261fb2 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09beta302.9fa6a261fb2"`
 - channels(sean): `"unstable-19.03pre152634.218ce4de508"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46867
