From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gogs: Non-NixOS installations need manual rewriting of git hooks on upgrade
Date: Tue, 03 Oct 2017 06:30:00 +0000
Message-ID: <30048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30048
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
During regular usage `gogs` creates `git` hooks that look like this:
```
#!/nix/store/p4csf5alczckcj6j4byc211kpw6ir0kz-coreutils-8.26/bin/env bash
"/nix/store/dbx6h0sa6z2jzd7jw2kyp5hygylhlv7p-gogs-0.9.113-bin/bin/gogs" update $1 $2 $3 --config=/home/gogs/custom/conf/app.ini'
```
This hard-coding of the installation directory of course leads to problems on an upgrade.
While on NixOS this is solved by the [gogs service module](https://github.com/NixOS/nixpkgs/blob/9d841295f3da4e02d7b7e87fac86b25cd1081f36/nixos/modules/services/misc/gogs.nix#L227) as discussed [here](https://github.com/NixOS/nixpkgs/pull/19361#issuecomment-255535192), upgrading gogs on Non-NixOS means one manually has to run "Rewrite all update hooks of repositories (needed when custom config path is changed)" in the admin-Dashboard.



## Technical details

* System: openSUSE 12
* Nix version: 1.11.7
* Nixpkgs version: 17.09pre102922.22c2651
* Sandboxing enabled: No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30048
