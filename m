From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snapper: DBus.Error.ServiceUnknown
Date: Mon, 31 Jul 2017 05:32:43 +0000
Message-ID: <27787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27787
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to use snapper but get an error.

### Steps to reproduce

```
nix-env -iA nixos.snapper

[root@nixos:~]# btrfs subvolume list /data
ID 258 gen 11 top level 5 path media
ID 259 gen 11 top level 5 path archiv
ID 260 gen 11 top level 5 path backup
ID 261 gen 12 top level 5 path upload

[root@nixos:~]# ll /data/
total 0
drwxr-xr-x 1 root root    0 Jul 31 04:44 archiv
drwxr-xr-x 1 root root    0 Jul 31 04:44 backup
drwxr-xr-x 1 root root    0 Jul 31 04:44 media
drwxr-xr-x 1 root root 1384 Jul 31 04:59 upload

[root@nixos:~]# snapper -c archiv create-config /data/archiv/
Failure (org.freedesktop.DBus.Error.ServiceUnknown).
```

Do i have to wait until https://github.com/NixOS/nixpkgs/pull/27154 lands in stable?

/cc @nckx @ck3d 

## Technical details

* System: NixOS 17.03.1621.0590ecbe9e (Gorilla)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.03.1621.0590ecbe9e"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27787
