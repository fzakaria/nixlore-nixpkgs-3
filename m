From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Mon, 15 Jun 2020 15:25:57 +0000
Message-ID: <85895.rc440258270@nixpkgs.nixlore.dev>
In-Reply-To: <85895.rc440253421@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev> <85895.rc440253421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#discussion_r440258270
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -236,6 +237,30 @@ in
>          '';
>        };
>  
> +      extraGrubInstallArgs = mkOption {
> +        default = [ ];
> +        example = [ "--modules=nativedisk ahci pata part_gpt part_msdos diskfilter mdraid1x lvm ext2" ];

Additionally, it's not clear if ordering is respected, this may be assumed by a user, especially in the first case, where he or she might want to do something like:

```{enableAhci ? true}:
  {
    achiStr = "" ++ lib.optionalString "ahci";
    extraGrubInstallArgs = [ "--modules=nativedisk" ahciStr "pata part_gpt part_msdos diskfilter mdraid1x lvm ext2" ]
  }
```

(Reading down, it looks like the arguments are just passed to the perl system command, so ordering is respected, and arguments can be combined and split.  So we are dealing with the first case.)
