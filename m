From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not install both opencv-python and gym
Date: Tue, 10 Dec 2019 09:31:28 +0000
Message-ID: <75428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75428
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I can not install both opencv and gym.

**To Reproduce**

I install opencv4 of python, But pip shows numpy only.
Then gym needs opencv-python, but it can not find opencv, then installing it fails.
```
$ nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'
"20.03pre194957.bef773ed53f"
$ nix-shell -p 'python3.withPackages (p: [p.opencv4 p.pip])' --run 'pip list'
these derivations will be built:
  /nix/store/b6x3jbqhqbfd3h3hmmbbam2a8s2rf61r-python3-3.7.5-env.drv
building '/nix/store/b6x3jbqhqbfd3h3hmmbbam2a8s2rf61r-python3-3.7.5-env.drv'...
created 413 symlinks in user environment
Package Version
------- -------
numpy   1.17.4 
pip     19.3.1 
```
```
$ nix-shell -p 'python3.withPackages (p: [p.gym])'
...
Executing pipInstallPhase
/build/gym-0.15.4/dist /build/gym-0.15.4
Processing ./gym-0.15.4-py3-none-any.whl
Requirement already satisfied: pyglet in /nix/store/jknl6aivyrlh9nq8dqw9f8s34fhdg6f5-python3.7-pyglet-1.4.2/lib/python3.7/site-packages (from gym==0.15.4) (1.4.2)
Requirement already satisfied: six in /nix/store/7lvbcvw7cl3y7fimw82kqn4c2k7iav9w-python3.7-six-1.12.0/lib/python3.7/site-packages (from gym==0.15.4) (1.12.0)
Requirement already satisfied: scipy in /nix/store/287yccca31b1p2p729n947b8ff4hx2kg-python3.7-scipy-1.3.2/lib/python3.7/site-packages (from gym==0.15.4) (1.3.2)
Requirement already satisfied: numpy>=1.10.4 in /nix/store/yhab45xhs0g01vpi1bbk4bb66bw9wi0y-python3.7-numpy-1.17.4/lib/python3.7/site-packages (from gym==0.15.4) (1.17.4)
ERROR: Could not find a version that satisfies the requirement opencv-python (from gym==0.15.4) (from versions: none)
ERROR: No matching distribution found for opencv-python (from gym==0.15.4)
builder for '/nix/store/0qzxq8yqqan1yysc212x4zizqr6l57sc-python3.7-gym-0.15.4.drv' failed with exit code 1
cannot build derivation '/nix/store/nlqhabx03ns4zwqd8z3cz3mrksfhhwrz-python3-3.7.5-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nlqhabx03ns4zwqd8z3cz3mrksfhhwrz-python3-3.7.5-env.drv' failed
```
**Expected behavior**

After installing opencv,  `pip list` should show opencv-python.
```
$ nix-shell -p 'python3.withPackages (p: [p.opencv4 p.pip])' --run 'pip list'
..
Package Version
------- -------
opencv-python ## See this line.
pip     19.3.1 
```
**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-47-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(junji-hashimoto): `"nixpkgs-20.03pre204216.cc6cf0a96a6"`
 - nixpkgs: `/home/junji-hashimoto/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75428
