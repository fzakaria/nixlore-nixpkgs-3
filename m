From: "VS-X" <VS-X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: undervolt: service contains "unrecognized arguments"
Date: Tue, 09 Jul 2019 10:03:37 +0000
Message-ID: <64475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64475
X-GitHub-Login: VS-X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If you try to enable `undervolt` service it would fail with `undervolt: error: unrecognized arguments: Restart=no`
I solved the issue by removing `Restart="no"` and `Type="oneshot'` from undervolt.nix, but I still don't understand why it fails, since the syntax seems to be correct.

### Steps to reproduce
add `services.undervolt.enable = true;` to configuration.nix


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.16, NixOS, 19.09pre184855.beff2f8d75e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre184855.beff2f8d75e, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64475
