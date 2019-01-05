From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: add RockPro64 support, fix Rock64 build, misc related changes
Date: Sat, 05 Jan 2019 03:05:22 +0000
Message-ID: <53170.rc245464472@nixpkgs.nixlore.dev>
In-Reply-To: <53170.patch.cc35ac70c6b4@nixpkgs.nixlore.dev>
References: <53170@nixpkgs.nixlore.dev> <53170.patch.cc35ac70c6b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53170#discussion_r245464472
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rkdeveloptool/default.nix b/pkgs/misc/rkdeveloptool/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  buildInputs = [ libusb1 ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/rockchip-linux/rkdeveloptool;
> +    description = "A tool from Rockchip to communicate with Rockusb devices";
> +    license = licenses.gpl2;
> +    maintainer = maintainers.lopsided98;

```suggestion
    maintainers =  [ maintainers.lopsided98] ;
```

I think that should fix the eval.
