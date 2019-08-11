From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sys-fs-fuse-connections.mount and sys-kernel-config.mount fail on testing kernel 5.2.8
Date: Sun, 11 Aug 2019 14:33:27 +0000
Message-ID: <66481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66481
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After upgrading kernel to 5.2.8 `sys-fs-fuse-connections.mount` and  `sys-kernel-config.mount` reliably fail on startup.

This appears to be a kernel bug, but maybe there is something we can do about it?
 
**Additional context**
This appears to be a kernel bug. See e.g. https://github.com/systemd/systemd/issues/4574
and https://bugzilla.kernel.org/show_bug.cgi?id=187421
Perhaps related: https://github.com/NixOS/nixpkgs/issues/2362

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.8, NixOS, 19.09pre188498.4557b9f1f50 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre188498.4557b9f1f50"`
 - channels(pantarhei): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66481
