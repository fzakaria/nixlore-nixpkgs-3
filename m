From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhcpcd service mysteriously starting after NixOS 19.03 -> 19.09 update
Date: Wed, 06 Nov 2019 16:24:36 +0000
Message-ID: <72416.c550387293@nixpkgs.nixlore.dev>
In-Reply-To: <72416@nixpkgs.nixlore.dev>
References: <72416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72416#issuecomment-550387293
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One difference I see is that on 19.03:

```ShellSession
$ nixos-option -I nixos-config=/etc/nixos/configuration.nix networking.useDHCP
Value:
false

Default:
true

…

Declared by:
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/tasks/network-interfaces.nix"

Defined by:
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/services/networking/networkmanager.nix"
```

whereas on 19.09:

```ShellSession
Value:
true

Default:
true

…

Declared by:
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/tasks/network-interfaces.nix"

Defined by:
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/tasks/network-interfaces.nix"
```

so now the following condition evaluates to `true`:

https://github.com/NixOS/nixpkgs/blob/d1473e031e9feb711ee2de8f823a04b984a068cf/nixos/modules/services/networking/dhcpcd.nix#L13-L14

**Edit:** Weirdly, https://github.com/NixOS/nixpkgs/blob/250fe56c099fbacef6e871af1003776375d09fca/nixos/modules/services/networking/networkmanager.nix#L520 is still there, and

```ShellSession
$ nixos-option -I nixos-config=/etc/nixos/configuration.nix networking.networkmanager.enable
Value:
true
```

so I do not see why it is not `false` any more. It is not being set to not `false` anywhere but the default value and tests, so the value from `networkmanager.nix` should still prevail.
