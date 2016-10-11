From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Tue, 11 Oct 2016 22:08:48 +0000
Message-ID: <15095.rc82900093@nixpkgs.nixlore.dev>
In-Reply-To: <15095.patch.d1030ef79e9e@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev> <15095.patch.d1030ef79e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#discussion_r82900093
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -21,6 +23,11 @@ in
>  
>      boot.kernelPackages = mkOption {
>        default = pkgs.linuxPackages;
> +      apply = kernelPackages: kernelPackages.override (self: super: {

Shouldn't this be `.extend`?
