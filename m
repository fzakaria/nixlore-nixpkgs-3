From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs: setup self-referential symlink
Date: Sun, 29 Apr 2018 20:08:06 +0000
Message-ID: <39682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39682
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to use fork of nixpkgs as a nix-channel:

```
$ sudo nix-channel --add https://github.com/yegortimoshenko/nixpkgs nixos
$ sudo nix-channel --update
$ sudo nixos-rebuild switch
```

Currently this results in the following error:

```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39682
base-commit: 6583ec598b912191206cbb61ed8a444f9334088f
