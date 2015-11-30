From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cannot coerce a set to a string` error when users.ldap.daemon.enable is false
Date: Mon, 30 Nov 2015 17:05:13 +0000
Message-ID: <11361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11361
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to configure LDAP, but the `users.ldap.daemon.enable` option is set to false, an error is thrown on running `nixos-rebuild`:

```
$ sudo nixos-rebuild switch --show-trace
building Nix...
building the system configuration...
error: while evaluating the attribute ‘activationScript’ of the derivation ‘nixos-15.09.597.71e29b4’ at /nix/store/m3fvi30ys8pm500lb87l7q8kh11nqamj-nixos-15.09.597.71e29b4/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:102:7:
while evaluating the attribute ‘system.activationScripts.script’ at /nix/store/m3fvi30ys8pm500lb87l7q8kh11nqamj-nixos-15.09.597.71e29b4/nixos/nixpkgs/nixos/modules/system/activation/activation-script.nix:58:9:
while evaluating ‘textClosureMap’ at /nix/store/m3fvi30ys8pm500lb87l7q8kh11nqamj-nixos-15.09.597.71e29b4/nixos/nixpkgs/lib/strings-with-deps.nix:69:35, called from /nix/store/m3fvi30ys8pm500lb87l7q8kh11nqamj-nixos-15.09.597.71e29b4/nixos/nixpkgs/nixos/modules/system/activation/activation-script.nix:79:18:
while evaluating ‘id’ at /nix/store/m3fvi30ys8pm500lb87l7q8kh11nqamj-nixos-15.09.597.71e29b4/nixos/nixpkgs/lib/trivial.nix:4:8, called from undefined position:
while evaluating the attribute ‘text’ at /nix/store/m3fvi30ys8pm500lb87l7q8kh11nqamj-nixos-15.09.597.71e29b4/nixos/nixpkgs/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute ‘text’ at /nix/store/m3fvi30ys8pm500lb87l7q8kh11nqamj-nixos-15.09.597.71e29b4/nixos/nixpkgs/lib/strings-with-deps.nix:76:38:
cannot coerce a set to a string, at /nix/store/m3fvi30ys8pm500lb87l7q8kh11nqamj-nixos-15.09.597.71e29b4/nixos/nixpkgs/nixos/modules/config/ldap.nix:192:53
```

I am guessing this is because `${ldapConfig}` is a set, here: https://github.com/NixOS/nixpkgs/blob/release-15.09/nixos/modules/config/ldap.nix#L194

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11361
