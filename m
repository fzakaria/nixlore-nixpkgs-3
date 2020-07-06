From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Option to use squashfs Nix store closure instead of virtfs access to host's store
Date: Mon, 06 Jul 2020 21:23:10 +0000
Message-ID: <72354.rc450487130@nixpkgs.nixlore.dev>
In-Reply-To: <72354.patch.345f1f8b7548@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev> <72354.patch.345f1f8b7548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354#discussion_r450487130
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -348,16 +352,41 @@ in
> [...]
> +    virtualisation.shareExchangeDir =
> +      mkOption {
> +        default = true;
> +        type = types.bool;
> +        description =
> +          ''
> +            Share /tmp/shared and /tmp/xchg with the host.  These are used
> +            for runInMachine, copy_from_{host,vm}, and coverage-data.

May want to use `<literal>` markup for easier reading, e.g.
```suggestion
            Share <literal>/tmp/shared</literal> and <literal>/tmp/xchg</literal> with the host.
            These are used for <literal>runInMachine</literal>, <literal>copy_from_{host,vm}</literal>,
            and <literal>coverage-data</literal>.
```
(Please check the manual builds after this, one can accidentlaly screw it up like I did [recently](https://github.com/NixOS/nixpkgs/pull/92240#issuecomment-653740926).)
