From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NIXPKGS_CONFIG should be documented, and maybe come from NIX_PATH
Date: Wed, 09 Aug 2017 19:23:07 +0000
Message-ID: <28085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28085
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`NIXPKGS_CONFIG` is currently fairly well-hidden - it's only mentioned in the release notes for its introduction in 2006.

Firstly, it would be nice to document this. There are some nice extra features, like the fact that it's [set by default](https://github.com/NixOS/nixpkgs/blob/5328aac7be5b7ebf794349f915a379efd04b018b/nixos/modules/programs/environment.nix#L20) on NixOs. This is quite a nice feature (although I had no idea it was there!), since it lets the Nixpkgs config be set once, globally.

However, I also wonder about whether an environment variable is the right way to do this - perhaps the value should come from the nix search path instead? In 7dacca324d9e86fe7f7fad450ec833c746f21415 Eelco makes a similar change to how overlays are configured, and it seems like the same argument should apply here.

But that would break the current behaviour on NixOS, since if the administrator sets `nix.nixPath` then that won't affect anybody using `nix-env` etc, whereas currently they will get the forced value from `NIXPKGS_CONFIG`. I don't know how much of a loss that would be - I doubt many people are using the feature since it's currently undocumented. And we already have this problem of incoherence between the user and system nixpkgs config if you use `nixpkgs.config`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28085
