From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nssTools seems to be the same package as nss
Date: Wed, 16 Oct 2019 21:58:50 +0000
Message-ID: <71267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71267
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nix-env -iA nixos.nss` and `nix-env -iA nixos.nssTools.tools` seem to install the exact same package.

I expect them to be different, and in particular, I expect `nssTools` to contain the `certutil` binary.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `pkgs.nss`
2. Install `pkgs.nssTools.tools`
3. Observe that the second package replaces the first, at the same store path.

**Expected behavior**
I expect these to be distinct packages, with `nssTools` containing at least `certutil`.

**Additional context**
It looks like this has been confusing people for a while.  See for example [this IRC log from a year ago](https://logs.nix.samueldr.com/nixos/2018-10-10#1539154275-1539154769;).

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.66, NixOS, 19.09pre188498.4557b9f1f50 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre188498.4557b9f1f50"`
 - channels(philandstuff): `"dhall, latest, nixos-stable-19.03.173077.28e64db237d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

Unfortunately, the nss package does not have any listed maintainers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71267
