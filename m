From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Update extraConfig example text
Date: Thu, 23 Apr 2020 00:06:50 +0000
Message-ID: <79406.rc413415620@nixpkgs.nixlore.dev>
In-Reply-To: <79406.patch.929195f2c132@nixpkgs.nixlore.dev>
References: <79406@nixpkgs.nixlore.dev> <79406.patch.929195f2c132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79406#discussion_r413415620
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -224,7 +224,11 @@ in
>  
>        extraConfig = mkOption {
>          default = "";
> -        example = "serial; terminal_output.serial";

Was the previous `terminal_output.serial` actually wrong?

It seems so to me: My grub2 console does not accept `terminal_output.serial`, only `terminal_output.serial` (with space instead of dot).

This would be useful to know, because there's still a use of that on current `master`, here: https://github.com/NixOS/nixpkgs/blob/44a502bf6d9c929b4d63ef65bdff4785a7543222/nixos/tests/installer.nix#L32
