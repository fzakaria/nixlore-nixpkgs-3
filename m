From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python wheel package is "empty"
Date: Wed, 15 Jun 2016 09:58:10 +0000
Message-ID: <16243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16243
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ tree /nix/store/lsg86rphp6lcadijmnyfbsl3dqy2ni2d-python2.7-wheel-0.29.0
/nix/store/lsg86rphp6lcadijmnyfbsl3dqy2ni2d-python2.7-wheel-0.29.0
├── lib
│   └── python2.7
│       └── site-packages
└── nix-support
    └── propagated-native-build-inputs
```
### Steps to reproduce

install wheel from pythonpackages in order to get setup.py bdist_wheel
## Technical details
```
$ nixos-version
16.09.git.47e8957 (Flounder)
$ nix-env --version
nix-env (Nix) 1.11.2
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03.923.9e959ce"

```
im running a nixos from a git checkout due to testing bug-fixes on gnome
im running a nix-env from the stable channel to work on my projects

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16243
