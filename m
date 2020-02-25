From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME module does not request certificate afte rebuild
Date: Tue, 25 Feb 2020 23:46:20 +0000
Message-ID: <81069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81069
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have configured the new ACME module (from 20.03) and after a rebuild nothing happened. I expected to have a certificate or a (failed) certificate request, but neither of these happened.

Apparently I have to wait four days until my certificates would automatically appear, that is a bit long.
```
NEXT                         LEFT        LAST                         PASSED  UNIT                            ACTIVATES
Wed 2020-02-26 01:01:55 CET  16min left  Tue 2020-02-25 01:01:55 CET  23h ago systemd-tmpfiles-clean.timer    systemd-tmpfiles-clean.service
Mon 2020-03-02 00:39:57 CET  4 days left n/a                          n/a     acme-hermes.lossy.network.timer acme-hermes.lossy.network.service
```

**To Reproduce**
Steps to reproduce the behavior:
1. Configure a certificate through security.acme
2. Rebuild
3. The certificate request doesn't happen before the systemd-timer is due

**Expected behavior**
I should have a certificate as soon as possible.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.5, NixOS, 20.09.git.e661d071f50 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre214664.d363be93b49, nixos-hardware, nixos-unstable-20.09pre214664.d363be93b49"`
 - channels(hexa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:

@m1cr0man

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81069
