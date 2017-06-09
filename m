From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using python.withPackages with nixpkgs-overlays does not work
Date: Fri, 09 Jun 2017 11:01:17 +0000
Message-ID: <26487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26487
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm currently trying to make `python.withPackages` work with some custom overlays, but can't find to make it work.
### Steps to reproduce
~/.config/nixpkgs/overlays/test.nix
```nix
self: super: with self;
{
  pythonPackages = super.pythonPackages.override {
    overrides = self: super: {
      my_stuff = pythonPackages.buildPythonPackage rec {
        pname = "pyaes";
        version = "1.6.0";
        name = "${pname}-${version}";
        src = pythonPackages.fetchPypi {
          inherit pname version;
          sha256 = "0bp9bjqy1n6ij1zb86wz9lqa1dhla8qr1d7w2kxyn7jbj56sbmcw";
        };
      };
    };
  };
  my_stuff = pythonPackages.buildPythonPackage rec {
    pname = "pyaes";
    version = "1.6.0";
    name = "${pname}-${version}";
    src = pythonPackages.fetchPypi {
      inherit pname version;
      sha256 = "0bp9bjqy1n6ij1zb86wz9lqa1dhla8qr1d7w2kxyn7jbj56sbmcw";
    };
  };
}
```

```
nix-shell -p 'python.withPackages(ps: [ps.my_stuff])'
```
gives
```
error: attribute ‘my_stuff’ missing, at (string):1:91
(use ‘--show-trace’ to show detailed location information)
```

whereas `nix-shell -p my_stuff` works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26487
