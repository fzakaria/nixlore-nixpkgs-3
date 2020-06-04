From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Thu, 04 Jun 2020 10:00:07 +0000
Message-ID: <77734.rc435136697@nixpkgs.nixlore.dev>
In-Reply-To: <77734.rc413393844@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev> <77734.rc413393844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r435136697
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/onedrive.nix b/nixos/modules/services/networking/onedrive.nix
> @@ -0,0 +1,88 @@
> [...]
> +  options.services.onedrive = {
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Enable OneDrive service";
> +    };
> +
> +     package = lib.mkOption {

I've left this in because onedrive upstream moves very fast, and there might be times where one is subscribed to a release channel but would like to use the latest package. For example in fact reportedly the version in stable has problems with onedrive business, and this pr-  https://github.com/NixOS/nixpkgs/pull/89198 upgrades the version. 

(I know it's possible to use a specific service from a specific channel/commit but that's a tiny bit more work than using a package from another channel)
