From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Aarch64 Netboot
Date: Sat, 25 Nov 2017 17:22:32 +0000
Message-ID: <32031.rc153050381@nixpkgs.nixlore.dev>
In-Reply-To: <32031.patch.08b8bc24cb81@nixpkgs.nixlore.dev>
References: <32031@nixpkgs.nixlore.dev> <32031.patch.08b8bc24cb81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32031#discussion_r153050381
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -126,6 +126,30 @@ in rec {
>        '';
>      };
>  
> +  netboot.aarch64-linux = let build = (import lib/eval-config.nix {

Don't you need to do something special here in case the `supportedSystems` parameter passed to the file doesn't include `aarch64`?
