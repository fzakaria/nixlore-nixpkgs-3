From: "maxdevjs" <maxdevjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Processing seems broken (again?)
Date: Fri, 22 Nov 2019 06:44:08 +0000
Message-ID: <73900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73900
X-GitHub-Login: maxdevjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

This issue has been previously referenced in #66518 and should have been fixed in #66740 . I tried to install Processing today and I get the same error described in #66518 .

```
hash mismatch in fixed-output derivation '/nix/store/74jkcqrddp7nxijr3ha09d2mnfck5836-reference.zip':
  wanted: sha256:0ai0cr62gc7n6y22ki3qibyj1qnlaxv1miqxmmahfk3hpbyfqz9n
  got:    sha256:198bpk8mzns6w5h0zdf50wr6iv7sgdi6v7jznj5rbsnpgyilxz35

cannot build derivation '/nix/store/bp16h84nmjx2fysz2ikaz41i5kw9hbwm-processing3-3.4.drv': 1 dependencies couldn't be built
```

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.77, NixOS, 19.03.173575.0e0ee084d6d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(max): `""`
 - channels(root): `"nixos-19.03.173663.6d448d7fbd6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Basically I get the old `3-3.4` and not the new `3.5.3`.

How can I have the fixed version? Is it not available for channel 19.03 (I already updated the channel)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73900
