From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dropbox-cli: No module named 'gi'
Date: Thu, 02 May 2019 04:37:41 +0000
Message-ID: <60714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60714
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `dropbox start -i` fails with message `ModuleNotFoundError: No module named 'gi'`.
https://github.com/NixOS/nixpkgs/pull/59115#issuecomment-488167567

### Steps to reproduce

```
> mv ~/.dropbox-dist ~/.dropbox-dist.bk
> nix-shell -p dropbox-cli --run 'dropbox start -i'
Starting Dropbox...Traceback (most recent call last):
  File "/nix/store/b4k8y53y9lk6avgqbpavm188vqmx1hxs-dropbox-cli-2019.02.14/bin/dropbox", line 1443, in start
    download()
  File "/nix/store/b4k8y53y9lk6avgqbpavm188vqmx1hxs-dropbox-cli-2019.02.14/bin/dropbox", line 294, in download
    import gi
ModuleNotFoundError: No module named 'gi'
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.9, NixOS, 19.09pre177249.dfd8f84aef1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre177249.dfd8f84aef1"`
 - channels(mnacamura): `"nixpkgs-19.09pre177248.ed1b59a98e7"`
 - nixpkgs: `/home/mnacamura/repos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60714
