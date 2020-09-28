From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Option to use squashfs Nix store closure instead of virtfs access to host's store
Date: Mon, 28 Sep 2020 08:12:52 +0000
Message-ID: <72354.rc495762546@nixpkgs.nixlore.dev>
In-Reply-To: <72354.rc450487130@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev> <72354.rc450487130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354#discussion_r495762546
X-GitHub-Login: aszlig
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

@nh2: ... or go even further and use `<filename/>` and `<function/>`:
```suggestion
            Share <filename class="directory">/tmp/shared</filename> and
            <filename class="directory">/tmp/xchg</filename> with the host.
            These are used for <function>runInMachine</function>,
            <literal>copy_from_{host,vm}</literal>, and
            <literal>coverage-data</literal>.
```
