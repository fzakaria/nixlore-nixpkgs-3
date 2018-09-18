From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm-manpages broken?
Date: Tue, 18 Sep 2018 19:26:00 +0000
Message-ID: <46854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46854
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On latest master and 18.09 channels I'm seeing this:

```
  unpacking sources
  unpacking source archive /nix/store/krj09whwsicv5hqnzi1qf44r78428h2f-llvm-6.0.1.src.tar.xz
  patching sources
  substituteStream(): ERROR: variable $lib is unset
```

For `llvmPackages_6.llvm-manpages`.

Having never seen this before thought I'd file an issue in case I missed some important change? :)

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.7, NixOS, 18.09beta302.9fa6a261fb2 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2dtz-mux-6fb06a5`
 - channels(will): `"nur-nopkgs, testing, unstable-19.03pre152504.56b9f6fc8e1, nixos-1609-16.09.1943.25f4906da6"`
 - channels(root): `"nixos-18.09beta302.9fa6a261fb2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46854
