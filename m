From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: result symlink stops buildPythonPackage
Date: Sat, 19 Mar 2016 09:05:29 +0000
Message-ID: <14043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14043
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running on the nixos-16.03 channel, I get this problem with `buildPythonPackage` which I didn't have on nixos-15.09.

I have a Python project outside of nixpkgs with a `default.nix` which looks something like this:
``` nix
# put this default.nix into a clone of https://github.com/pypa/sampleproject
{ sampleproject ? { outPath = ./.; name = "sampleproject"; }
, pkgs ? import <nixpkgs> {}
}:

let
  pkg = with pkgs.python35Packages;
    buildPythonPackage rec {
      name = "sampleproject-${version}";
      version = "1.2.0";
      src = [ sampleproject ];
      propagatedBuildInputs = [ peppercorn ];

      # workaround
      #buildInputs = [ (reallyEnsureNewerSourcesHook { year = "1980"; }) ];
    };

  reallyEnsureNewerSourcesHook = with pkgs; { year }: makeSetupHook {}
    (writeScript "ensure-newer-sources-hook.sh" ''
      postUnpackHooks+=(_reallyEnsureNewerSources)
      _reallyEnsureNewerSources() {
        echo "hack hack"
        '${findutils}/bin/find' -L "$sourceRoot" \
          '!' -newermt '${year}-01-01' -xtype l -print -exec rm '{}' '+'

        '${findutils}/bin/find' "$sourceRoot" \
          '!' -newermt '${year}-01-01' -exec touch -d '${year}-01-02' '{}' '+'
      }
    '');

in
  pkg
```
The problem is, second time I build, it will fail with this message:
```
these derivations will be built:
  /nix/store/h2056zzy5yf27qhvvd0xnd508maalh7h-python3.5-sampleproject-1.2.0.drv
building path(s) ‘/nix/store/di8plg0vw2kfzimww8vqsxyzkm96m69f-python3.5-sampleproject-1.2.0’
unpacking sources
unpacking source archive /nix/store/qyw10kw3va5j7xlpf1swf6lgh2i781bx-sampleproject
source root is sampleproject
touch: setting times of 'sampleproject/result': Operation not permitted
builder for ‘/nix/store/h2056zzy5yf27qhvvd0xnd508maalh7h-python3.5-sampleproject-1.2.0.drv’ failed with exit code 1
error: build of ‘/nix/store/h2056zzy5yf27qhvvd0xnd508maalh7h-python3.5-sampleproject-1.2.0.drv’ failed
```
If I uncomment the workaround above, problem goes away.

Considering that symlinks can't be included in the Python Wheel zip file, one solution could be to delete the symlinks in the `ensureNewerSourcesHook`. Another solution could be to silently ignore errors coming from the touch command.

Cheers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14043
