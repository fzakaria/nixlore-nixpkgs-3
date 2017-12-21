From: "gleber-da" <gleber-da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: PYTHONNOUSERSITE propagates from Python binaries to whatever they run
Date: Thu, 21 Dec 2017 00:03:35 +0000
Message-ID: <32915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32915
X-GitHub-Login: gleber-da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We have observed this with `ansible-playbook`. Our playbook executes a python script inside, which was doing
```
pip3 install --user pyyaml
python3 -c 'import yaml'
```
and it was failing, since `python3` binary would pick up the env variable set in the `ansible-playbook` binary.

### Steps to reproduce
```
nix-shell -p ansible --run "ansible localhost -a python3.6"
```
and then type
```py
import sys
sys.path
```
and check if there's `~/.local/lib/python2.6/site-packages` or similar package. If it is not there, the issue stands.

## Technical details

Possible solution would to replace use of `PYTHONNOUSERSITE` with `-s` argument to Python binary.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.3.0, macOS 10.13.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15pre4522_506828d0`
 - channels(gleber): `"nixpkgs-18.03pre122585.b212125b541"`
 - nixpkgs: `/Users/gleber/code/foo/bar/lib/gc-roots/nixpkgs-snapshot`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32915
