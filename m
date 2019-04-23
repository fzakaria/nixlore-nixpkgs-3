From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: It's not clear how to enable core dumps
Date: Tue, 23 Apr 2019 12:25:53 +0000
Message-ID: <60088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60088
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In best case `systemd.coredump.enable = true;` would be enough.

But the description says: "Note that this alone is not enough to enable core dumps."

https://nixos.org/nixos/options.html#coredump

So when it's not possible to extend this option, please add a section to the manual with detailed instructions and code.

I tried this, but `coredumpctl` still shows no coredumps. But i'm not sure it should.

```
  # enable core dumps
  systemd.coredump.enable = true;
  security.pam.loginLimits = [
    { domain = "*"; item = "core"; type = "soft"; value = "unlimited"; }
  ];
  systemd.extraConfig = "DefaultLimitCORE=1000000";
```

I have rebootet after the rebuild.

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172312.330b9fac600 (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172312.330b9fac600, nixos-hardware, nixos-unstable-19.09pre176329.d2602779281"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60088
