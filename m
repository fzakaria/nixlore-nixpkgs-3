From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix shell into python package with c extensions fails building
Date: Mon, 14 Nov 2016 18:24:29 +0000
Message-ID: <20415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20415
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

* at `setup.py develop` time nix considers the output path for build_ext -i impure and not usable and errors building
* a call to `setup.py build_ext -i` is needed to get things working
* once the build is done nix-shell can go into the folder manually

### Steps to reproduce

* clone from https://github.com/RonnyPfannschmidt/borg/tree/nix
* nix-shell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20415
