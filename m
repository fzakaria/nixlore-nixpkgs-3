From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option broken and 18.09 beta
Date: Wed, 03 Oct 2018 14:25:50 +0000
Message-ID: <47722.c426657362@nixpkgs.nixlore.dev>
In-Reply-To: <47722@nixpkgs.nixlore.dev>
References: <47722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47722#issuecomment-426657362
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~ $ nixos-version && nixos-option networking.useDHCP
18.09.git.c922e20 (Jellyfish)
Value:
false

Default:
true

Example:
error: attribute 'example' missing

Description:

"Whether to use DHCP to obtain an IP address and other\nconfiguration for all network interfaces that are not manually\nconfigured.\n"

Declared by:
  "/etc/nixos/nixpkgs/nixos/modules/tasks/network-interfaces.nix"

Defined by:
  "/etc/nixos/nixpkgs/nixos/modules/services/networking/networkmanager.nix"
```

Weird!

Works fine on `18.09.git.7f70ebf (Jellyfish)` too here.

> Seems to be a fairly simple case of nixos-option capturing all the output of nix-instantiate, including the missing-NIX_PATH-entry warning. I'll have a look at fixing this.

Ah, this might explain why I'm not having the issue, I set my own NIX_PATH, nothing is from the defaults.
