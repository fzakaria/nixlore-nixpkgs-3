From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python.withPackages: propagatedBuildInputs don't populate site-packages
Date: Wed, 21 Aug 2019 17:36:11 +0000
Message-ID: <67211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67211
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I wanted to use `fire`, but it didn't work out of box. I've made an override (using `python.override`) and created an environment with `myPyEnv.withPackages (p: [ p.fire ])`. However, still got an error
```
ModuleNotFoundError: No module named 'termcolor'
```
Which is strange, as I've explicitly added `self.termcolor` to `propagatedBuildInputs` of `fire`.

When running with `myPyEnv.withPackages (p: [ p.fire p.termcolor ])`, all works fine.

**To Reproduce**
```
with import <nixpkgs> {};
let
    py = python3.override {
        self = py;
        packageOverrides = self: super: {
            fire = super.fire.overrideAttrs (old: rec {
                version = "0.2.1";
                src = super.fetchPypi {
                    inherit version;
                    inherit (old) pname;
                    sha256 = "6865fefc6981a713d2ce56a2a2c92c56c729269f74a6cddd6f4b94d16ae084c9";
                };
                propagatedBuildInputs = old.propagatedBuildInputs ++ [
                    self.termcolor
                ];
                patches = [];
                doCheck = false;
            });
        };
    };
    pyEnv = py.withPackages (p: with p; [ fire ]);
    example = pkgs.writeScript "example.py" ''
        import fire
        def main():
            pass
        fire.Fire()
    '';
in runCommand "fire-build" {} ''
    ${pyEnv}/bin/python ${example}
''
```
**Expected behavior**
Well, I've expected propagatedBuildInputs are propagated to `withPackages` env as well.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.4, NixOS, 19.09.git.a99a93b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6526_9f99d624`
 - channels(root): `"nixpkgs-19.09pre178281.76fad451105, calibre-nixpkgs, nixos-19.03pre155751.45a419ab5a2"`
 - channels(danbst): `"nixpkgs-master"`
 - nixpkgs: `/home/danbst/dev/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67211
