From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XDG_RUNTIME_DIR is not set
Date: Tue, 18 Sep 2018 11:52:31 +0000
Message-ID: <46826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46826
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After bumping my system from `6993f19098f121bb6ba2199896e5b9bcffd3cb9a` to `ad755cc59d4af394f35c0245d370a8a915696f65` this morning, several issues cropped up. This is one of them.

`XDG_RUNTIME_DIR` is unset, which causes `systemctl --user` to not function (and probably other things, but I haven't noticed any more yet).

```
❯ systemctl --user status
Failed to read server status: Process org.freedesktop.systemd1 exited with status 1
```

### Steps to reproduce
Rebuild your system on `ad755cc59d4af394f35c0245d370a8a915696f65`, reboot, then `systemctl --user`.

## Technical details

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.7, NixOS, 19.03.git.ad755cc (Koi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos"`
 - channels(chris): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46826
