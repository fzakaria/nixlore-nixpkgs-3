From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Option to use squashfs Nix store closure instead of virtfs access to host's store
Date: Mon, 06 Jul 2020 21:34:05 +0000
Message-ID: <72354.rc450491683@nixpkgs.nixlore.dev>
In-Reply-To: <72354.patch.345f1f8b7548@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev> <72354.patch.345f1f8b7548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354#discussion_r450491683
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -348,16 +352,41 @@ in
> [...]
>          description =
>            ''
>              The list of paths whose closure is registered in the Nix
> -            database in the VM.  All other paths in the host Nix store
> -            appear in the guest Nix store as well, but are considered
> -            garbage (because they are not registered in the Nix
> -            database in the guest).
> +            database in the VM.  If virtualisation.shareNixStore is true,

```suggestion
            database in the VM.  If <option>virtualisation.shareNixStore</option> is true,
```
