From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reduce default value for "binary-caches-parallel-connections" from 150 to 40
Date: Wed, 26 Aug 2015 09:36:09 +0000
Message-ID: <9453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9453
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When nix download many files (typically in `nixos-rebuild`), I often see the following error:

```
download-from-binary-cache.pl: still waiting for ... after 5 seconds
```

repeated dozens of times; the downloads do not make any progress. This issue was reported earlier, by multiple users, as `https://github.com/NixOS/nixpkgs/issues/5546`, but this URL returns 404 now.

The problem is probably related to the network equipment behind my internet connection. It looks like the router does not like that `download-from-binary-cache.pl` is suddenly opening 150 concurrent connections to the (same?) server. It could also be related to the fact that I'm running NixOS inside VirtualBox on OS X.

A workaround for me is to add `binary-caches-parallel-connections = 40` to my `/etc/nix/nix.conf`. If you're using `nix-env` you can use `--option binary-caches-parallel-connections 40` instead; for `nixos-rebuild` nix.conf seems to be the place to change. (As a side note, it's actually not easy to change this setting for `nixos-rebuild` as `nix.conf` is in the read-only nix store and can only be changed using `nixos-rebuild`. I temporarily change it to a regular file to work around this chicken-and-egg problem.)

This problem occur frequently. My take is that the [default setting](https://github.com/NixOS/nix/blob/b2798902eaf30aa3aef6bcab76b52a7047961725/scripts/download-from-binary-cache.pl.in#L24) of 150 connections is excessive for a lot of home routers. How about reducing this number to 40 as a default setting?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9453
