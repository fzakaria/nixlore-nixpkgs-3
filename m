From: "AntonyBrand" <AntonyBrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flask doesn't work with nix-shell
Date: Tue, 03 Jul 2018 17:08:23 +0000
Message-ID: <42924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42924
X-GitHub-Login: AntonyBrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When creating a project, flask messed up the $PATH horribly. Something to do with setuptools

### Steps to reproduce
1.  Create default.nix:
```
with import<nixpkgs> {};
stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv { name = name; paths = buildInputs; };
  buildInputs = [
  python3
  python36Packages.flask
  ];
}
```
2. Run `nix-shell`, see:
```
[nix-shell:~/repos/the_glastonbury_map]$ ./run_server 
 * Serving Flask app "application.py" (lazy loading)
 * Environment: development
 * Debug mode: on
 * Running on http://127.0.0.1:5000/ (Press CTRL+C to quit)
 * Restarting with stat
  File "/nix/store/jx467x1rpga9ic0fjp5qygd1ja3rsnli-python3.6-Flask-1.0.2/bin/flask", line 2
    export PATH='/nix/store/89ammdpygm0cx2y4184x4kfvsncc0dsr-python3-3.6.5/bin:/nix/store/jx467x1rpga9ic0fjp5qygd1ja3rsnli-python3.6-Flask-1.0.2/bin:/nix/store/amah49jgii6lbvq3igmncjmll34qm71i-python3.6-setuptools-39.2.0/bin'${PATH:+':'}$PATH
              ^
SyntaxError: invalid syntax
```
(note that run_server comes from @rebeccaskinner  [demo repo](https://github.com/rebeccaskinner/py-todo) which accompanies her [blog post](http://rebeccaskinner.net/blog/python_and_nix/)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
[nix-shell:~/repos/the_glastonbury_map]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/5ljwbw3adks6cwxbc9mvvn2k0zb7b1d2-DarwinTools-1
  /nix/store/fvr8sb8ad6yjramxn4nqlyijmbhx3rk2-nix-info
copying path '/nix/store/5ljwbw3adks6cwxbc9mvvn2k0zb7b1d2-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/fvr8sb8ad6yjramxn4nqlyijmbhx3rk2-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 15.4.0, macOS 10.11.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(antonybrand): `"unstable-18.09pre144939.14a9ca27e69"`
 - channels(root): `"nixpkgs-18.09pre144939.14a9ca27e69"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42924
