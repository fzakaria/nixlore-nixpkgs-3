From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.resolvconf.useHostResolvConf seems to be unused
Date: Sun, 24 Nov 2019 11:27:00 +0000
Message-ID: <74028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74028
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`networking.resolvconf.useHostResolvConf` seems to be unused in NixOS. Instead it seems to be a duplicate of `networking.useHostResolvConf`. When greping for the option, only references of the later are found.

**Metadata**

```
nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 19.09.1320.4ad6f1404a8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"home-manager, nixos-unstable-20.03pre202088.e89b21504f3, nixpkgs-19.09.1320.4ad6f1404a8"`
 - channels(addy): `"home-manager, nixos-unstable-20.03pre202088.e89b21504f3, nixpkgs-19.09.1320.4ad6f1404a8"`
 - nixpkgs: `/home/addy/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - networking.resolvconf
  - networking
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74028
