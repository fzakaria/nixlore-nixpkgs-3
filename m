From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gogs: Wrapper causes symlinks to be created all over the place
Date: Wed, 02 Aug 2017 08:30:16 +0000
Message-ID: <27866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27866
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Since the wrapper for `gogs` includes the  [line](https://github.com/NixOS/nixpkgs/blob/f5fa5fa4d629a0dbc8033d86f1d5c6b2eb531f96/pkgs/applications/version-management/gogs/default.nix#L39) `--run "ln -fs $data/{public,templates} ."` some symbolic link is created whenever `gogs` is run.
It seems that odd behaviour can be worked around by setting `GOGS_WORK_DIR`, which the wrapper `cd`s to.
However there is a slight problem with that: `gogs` creates `git` hooks that look like that:
```
#!/nix/store/p4csf5alczckcj6j4byc211kpw6ir0kz-coreutils-8.26/bin/env bash
"/nix/store/dbx6h0sa6z2jzd7jw2kyp5hygylhlv7p-gogs-0.9.113-bin/bin/gogs" update $1 $2 $3 --config=/home/gogs/custom/conf/app.ini'
```
This has the following downsides:
- Gogs creates a symlink on every update of the repository.
- On every new install of `gogs`, one needs to run the "Rewrite all update hook of repositories (needed when custom config path is changed)" in the admin-Dashboard.


## Technical details

* System: openSUSE 12
* Nix version: 1.11.7
* Nixpkgs version: 17.09pre102922.22c2651
* Sandboxing enabled: No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27866
