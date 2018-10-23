From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overriding gtk2hs-buildtools through overrides is not complete
Date: Tue, 23 Oct 2018 15:29:35 +0000
Message-ID: <48891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48891
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I want to use a different version of `gtk2hs-buildtools`. However if I simply do

```
myPackages = haskellPackages.override { overrides = self: super: gtk2hs-buildtools = {…}; };
```

It does not override all the uses of gtk2hs-buildtools.

Notably in `configuration-common.nix` (and `configuration-nix.nix`) we can find the following lines:

```
  gio = disableHardening (addPkgconfigDepend (addBuildTool super.gio self.buildHaskellPackages.gtk2hs-buildtools) pkgs.glib) ["fortify"];
  glib = disableHardening (addPkgconfigDepend (addBuildTool super.glib self.buildHaskellPackages.gtk2hs-buildtools) pkgs.glib) ["fortify"];
```

These are pulled in by things such as `gtk` package. It appears to me that this is what uses the gtk2hs-buildtools from non-overriden package set.


### Steps to reproduce

Override gtk2hs-buildtools to a different version through overrides. Depend on `gtk` Haskell package from that override package set. See both versions being pulled in.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.15, NixOS, 19.03.git.7a10601 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6377_954d1f4d`
 - channels(root): `"nixos-17.09.3269.14f9ee66e63"`
 - nixpkgs: `/home/shana/programming/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48891
