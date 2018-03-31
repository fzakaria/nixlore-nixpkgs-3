From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `haskellPackages.hlibsass` is unusable
Date: Sat, 31 Mar 2018 19:36:23 +0000
Message-ID: <38253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38253
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It does not build. 
```
/tmp/nix-build-hlibsass-0.1.6.1.drv-0/hlibsass-0.1.6.1/dist/build/libHShlibsass-0.1.6.1-2MNBVN1xUUtApNgmcK96rT-ghc8.2.2.so: undefined reference to `sass_resolve_file'
/tmp/nix-build-hlibsass-0.1.6.1.drv-0/hlibsass-0.1.6.1/dist/build/libHShlibsass-0.1.6.1-2MNBVN1xUUtApNgmcK96rT-ghc8.2.2.so: undefined reference to `sass_option_get_plugin_path'
```

### Steps to reproduce

```bash
$ cd nixpkgs
$ nix-build . -A haskellPackages.hlibsass
```

## Resolution 

I was able to get past this by editing `... libsass/default.nix` and setting the version to `3.4.3`. This is not a real fix, as we probably dont want to downgrade this package, but use the right version in `hackage-packages.nix`. 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.65, NixOS, 17.09.2182.7f6f0c49f0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - channels(isaac): `"nixos-17.09.3200.f4f3e19eac8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38253
