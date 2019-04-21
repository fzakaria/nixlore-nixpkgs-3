From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox: add swap file
Date: Sun, 21 Apr 2019 03:05:42 +0000
Message-ID: <57557.c485220766@nixpkgs.nixlore.dev>
In-Reply-To: <57557@nixpkgs.nixlore.dev>
References: <57557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57557#issuecomment-485220766
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

❌ The option 'swap' [...] does not exist.

```
~/tmp/nixpkgs/nixpkgs 1 $ nix-instantiate --show-trace nixos/release-combined.nix -A nixos.ova.x86_64-linux
error: while evaluating anonymous function at /Users/samuel/tmp/nixpkgs/nixpkgs/nixos/release-combined.nix:20:34, called from undefined position:
while evaluating 'removeMaintainers' at /Users/samuel/tmp/nixpkgs/nixpkgs/nixos/release-combined.nix:17:23, called from /Users/samuel/tmp/nixpkgs/nixpkgs/nixos/release-combined.nix:20:37:
while evaluating anonymous function at /Users/samuel/tmp/nixpkgs/nixpkgs/nixos/release.nix:184:48, called from /Users/samuel/tmp/nixpkgs/nixpkgs/lib/attrsets.nix:292:43:
while evaluating 'hydraJob' at /Users/samuel/tmp/nixpkgs/nixpkgs/lib/customisation.nix:157:14, called from /Users/samuel/tmp/nixpkgs/nixpkgs/nixos/release.nix:188:5:
while evaluating the attribute 'config.system.build.virtualBoxOVA' at /Users/samuel/tmp/nixpkgs/nixpkgs/nixos/lib/eval-config.nix:58:5:
while evaluating the attribute 'config' at /Users/samuel/tmp/nixpkgs/nixpkgs/lib/modules.nix:87:25:
while evaluating 'yieldConfig' at /Users/samuel/tmp/nixpkgs/nixpkgs/lib/modules.nix:74:29, called from /Users/samuel/tmp/nixpkgs/nixpkgs/lib/modules.nix:73:16:
while evaluating anonymous function at /Users/samuel/tmp/nixpkgs/nixpkgs/lib/modules.nix:80:24, called from /Users/samuel/tmp/nixpkgs/nixpkgs/lib/modules.nix:80:11:
while evaluating anonymous function at /Users/samuel/tmp/nixpkgs/nixpkgs/lib/modules.nix:81:26, called from /Users/samuel/tmp/nixpkgs/nixpkgs/lib/modules.nix:81:13:
The option `swap' defined in `/Users/samuel/tmp/nixpkgs/nixpkgs/nixos/modules/virtualisation/virtualbox-image.nix' does not exist.
Command exited with non-zero status 1
```

Hopefully once NixOS/ofborg#342 is merged this will be made more evident, since it also made the `tested` job of `nixos:trunk-combined` disappear.

See #59945
