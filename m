From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage libgmp.so.10 cannot open shared object file
Date: Sat, 02 Feb 2019 15:18:01 +0000
Message-ID: <55085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55085
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using `dockerTools.buildImage` to build docker image for Haskell program is broken. It's possible to build the image but it's not possible to run a Haskell program within the container due to:

```
error while loading shared libraries: libgmp.so.10: cannot open shared object file: No such file or directory
```

### Steps to reproduce

define simple build using buildImage with Haskell program.

[example](https://github.com/turboMaCk/planning-game/blob/master/default.nix#L12-L20)


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.96, NixOS, 18.09.2095.7e15417e423 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(marek): `"nixos-19.03pre166987.bc41317e243"`
 - channels(root): `"nixos-18.09.2095.7e15417e423"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55085
