From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: Init at 0.9.1
Date: Sat, 09 Jun 2018 17:41:56 +0000
Message-ID: <41738.rc194234646@nixpkgs.nixlore.dev>
In-Reply-To: <41738.patch.d29095fa5056@nixpkgs.nixlore.dev>
References: <41738@nixpkgs.nixlore.dev> <41738.patch.d29095fa5056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41738#discussion_r194234646
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tiscamera/default.nix b/pkgs/os-specific/linux/tiscamera/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  preBuild = ''
> +    export LD_LIBRARY_PATH=$PWD/src:$LD_LIBRARY_PATH
> +  '';
> +
> +  meta = with lib; {
> +    description = "The Linux sources and UVC firmwares for The Imaging Source cameras";
> +    homepage = https://github.com/TheImagingSource/tiscamera;
> +    licenses = with licenses; [ asl20 ];

`license = with licenses; [ asl20 ];`
fixes eval.
