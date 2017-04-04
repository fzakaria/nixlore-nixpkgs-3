From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.basemap: Python interpreter cannot import basemap
Date: Tue, 04 Apr 2017 12:43:03 +0000
Message-ID: <24621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24621
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to run a nix-shell with several python packages. One of them is basemap.
I cannot successfully import basemap however.
Oddly enough it works when using `ipython` as REPL.

### Steps to reproduce

```
nix-shell -p pythonPackages.basemap  --pure --run "python -c 'import mpl_toolkits.basemap'"
```
outputs: `ImportError: No module named basemap`

However if we use `ipython` it works:

```
nix-shell -p pythonPackages.basemap pythonPackages.ipython --pure --run "ipython -c 'import mpl_toolkits.basemap'"
```

## Technical details

* System: openSUSE13
* Nix version: 1.11.6
* Nixpkgs version: "17.09pre104446.09c91f5"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24621
