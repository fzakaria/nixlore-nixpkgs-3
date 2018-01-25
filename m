From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boost missing dependency on which
Date: Thu, 25 Jan 2018 18:00:17 +0000
Message-ID: <34263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34263
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While building boost I see this error:
```
./bootstrap.sh: line 27: which: command not found
```

### Steps to reproduce

```
$ nix-build -A boost164
...
./bootstrap.sh: line 27: which: command not found
```

```
$ shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.71, NixOS, 17.09.git.cae4047 (Hummingbird)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-14.12.335.676e8d7"`
 - channels(ivan): `"nixos-14.12.801.221101a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34263
