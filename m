From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 09 Sep 2019 16:52:18 +0000
Message-ID: <68193.rc322347310@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r322347310
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,599 @@
> [...]
> +
> +    out << "\n\nDefault:\n";
> +    printAttr(ctx, out, "default", option);
> +
> +    out << "\n\nType:\n";
> +    printAttr(ctx, out, "type.description", option);
> +
> +    out << "\n\nExample:\n";

This should maybe be conditional on whether the option has an example:
```
$ ./result/bin/nixos-option services.xserver.enable
Value:
true

Default:
false

Type:
"boolean"

Example:
«error: attribute 'example' in selection path 'example' not found»

Description:
''
  Whether to enable the X server.
''

Declared by:
[ "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/xserver.nix" ]

Defined by:
[ "/etc/nixos/x11-small.nix" ]

```
