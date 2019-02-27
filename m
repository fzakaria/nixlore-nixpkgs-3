From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install and use run-clang-tidy.py?
Date: Wed, 27 Feb 2019 22:12:39 +0000
Message-ID: <33386.c468051779@nixpkgs.nixlore.dev>
In-Reply-To: <33386@nixpkgs.nixlore.dev>
References: <33386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33386#issuecomment-468051779
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not appear that putting `llvmPackages_6.clang-unwrapped.python` in the `buildInputs` of a nix-shell description is sufficient to get `run-clang-tidy.py` on the `PATH`. 
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.102, NixOS, 18.09.2266.aabc61049c0 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(siddharthist): `"unstable-19.03pre164964.b0f40b78513"`
 - channels(root): `"nixos-18.09.2266.aabc61049c0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
