From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Tue, 11 Oct 2016 23:22:48 +0000
Message-ID: <15095.rc82909834@nixpkgs.nixlore.dev>
In-Reply-To: <15095.rc82900093@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev> <15095.rc82900093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#discussion_r82909834
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -21,6 +23,11 @@ in
>  
>      boot.kernelPackages = mkOption {
>        default = pkgs.linuxPackages;
> +      apply = kernelPackages: kernelPackages.override (self: super: {

Oh, yikes. Yes -- thanks for catching that. Didn't catch that after the renaming `override` to `extend`.
