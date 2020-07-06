From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Option to use squashfs Nix store closure instead of virtfs access to host's store
Date: Mon, 06 Jul 2020 21:33:45 +0000
Message-ID: <72354.rc450491556@nixpkgs.nixlore.dev>
In-Reply-To: <72354.patch.345f1f8b7548@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev> <72354.patch.345f1f8b7548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354#discussion_r450491556
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -348,16 +352,41 @@ in
> [...]
> +        type = types.bool;
> +        description =
> +          ''
> +            Allow the guest to see the host's Nix store.  Recommended --
> +            this makes building the VM much faster requires less disk
> +            space.  Disable to give the guest a separate, fresh store
> +            in a squashfs that contains only the closure of the guest's
> +            dependencies.

I think the wording `that contains only the closure of the guest's dependencies` is a bit misleading, because it may be understood as that if you `shareNixStore = true`, then all of the hosts nix store is shared with the guest:

Even if you share the nix store with the host, only the closure of the guest's dependencies are "available" in the nix store; all the store paths are present _as files_ in `/nix/store`, but most of those are not `valid` (registered in the sqlite DB).

This recently tricked me: https://discourse.nixos.org/t/how-to-build-a-nixos-vm-with-nix-in-which-nixos-rebuild-is-a-no-op/7937

Because of this ambiguity, I think we should add an explicit:
```suggestion
            dependencies.
            Note that even with <literal>virtualisation.shareNixStore = true;</literal>,
            not the entire host Nix store is available in the guest Nix store:
            While all <literal>/nix/store</literal> files will be present, only the ones
            pulled in by <option>virtualisation.pathsInNixDB</option>
            will be registered as valid in the Nix store database.
```
