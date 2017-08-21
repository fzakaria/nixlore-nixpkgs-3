From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uwsgi not finding python packages
Date: Mon, 21 Aug 2017 06:31:44 +0000
Message-ID: <28429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28429
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to set up a simple Django website with uwsgi. However, uwsgi doesn't find the Python package I'm listing in `pythonPackages`.

### Steps to reproduce

Relevant bits from my configuration (some names changed):
```
myproject = pkgs.python3Packages.buildPythonPackage rec {
  name = "myproject-${version}";
  version = "1.0";
  src = pkgs.fetchFromGitHub {
    owner = "myname";
    repo = "myproject";
    rev = version;
    sha256 = "0szalvbv8wc1lsldk3zhb4hx02nmd1pk0yff3smivbk4c93ma4ck";
  };
  doCheck = false;
  propagatedBuildInputs = with pythonPackages; [ somepackages ];
}
```
and
```
    services.uwsgi = {
      enable = true;
      plugins = [ "python3" ];
      instance = {
        type = "emperor";
        vassals = {
          myproject = {
            type = "normal";
            pythonPackages = self: with self; [
              myproject
            ];
            module = "myproject.wsgi";
            socket = "${config.services.uwsgi.runDir}/myproject.sock";
          };
        };
      };
    };
```
In `journalctl -u uwsgi`, I can see the following lines:
```
added /nix/store/7bgyj23mh5wsc4dg5p7cd7hw1yqkfgx2-python3-3.5.3-env/lib/python3.5/site-packages/ to pythonpath.
ImportError: No module named 'myproject'
unable to load app 0 (mountpoint='') (callable not found or import error)
*** no app loaded. going in full dynamic mode ***
```
I can't even locate `myproject` in nix store, so it seems it doesn't even get installed at all. Am I doing something wrong or is uwsgi service somehow broken? I couldn't find any decent documentation about it.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
# nixos-version
17.09.git.34e35df (Hummingbird)
```
* Nix version: (run `nix-env --version`)
```
# nix-env --version
nix-env (Nix) 1.11.9
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09.git.34e35df896"
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
# grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = true
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28429
