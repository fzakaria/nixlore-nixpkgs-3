From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `reboot` and `poweroff` don't work
Date: Tue, 18 Sep 2018 11:54:53 +0000
Message-ID: <46827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46827
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After bumping my system from `6993f19098f121bb6ba2199896e5b9bcffd3cb9a` to `ad755cc59d4af394f35c0245d370a8a915696f65` this morning, several issues cropped up. This is one of them.

```
❯ poweroff
Failed to set wall message, ignoring: Interactive authentication required.
Failed to power off system via logind: Interactive authentication required.
Failed to talk to init daemon.
```

If you're the only user on the system, polkit should give you some amount of root permissions, which allows for example to reboot or power the system down, for desktop user convenience. This worked before, and now doesn't.

### Steps to reproduce
Rebuild your system on `ad755cc59d4af394f35c0245d370a8a915696f65`, reboot, then try to `poweroff`.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/46827
