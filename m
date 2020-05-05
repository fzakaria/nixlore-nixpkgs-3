From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix vulkan icd filename
Date: Tue, 05 May 2020 11:19:32 +0000
Message-ID: <86834.rc420034703@nixpkgs.nixlore.dev>
In-Reply-To: <86834.patch.0f322400ea57@nixpkgs.nixlore.dev>
References: <86834@nixpkgs.nixlore.dev> <86834.patch.0f322400ea57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86834#discussion_r420034703
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -73,8 +73,14 @@ installPhase() {
>              else
>                  sed -E "s#(libGLX_nvidia)#$i/lib/\\1#" nvidia_icd.json > nvidia_icd.json.fixed
>              fi
> -            install -Dm644 nvidia_icd.json.fixed $i/share/vulkan/icd.d/nvidia.json
> +
> +            if [ "$system" = "x86_64-linux" ]; then
> +                install -Dm644 nvidia_icd.json.fixed $i/share/vulkan/icd.d/nvidia_icd.x86_64.json
> +            elif [ "$system" = "i686-linux" ]; then

Unfortunately, this only works with the legacy driver versions. In the newer ones, the 32bit libs are bundeled in the x86_64 package, so `$system` will always be x86_64
```
$ nix-build -A linuxPackages.nvidia_x11.lib32
$ ls result-lib32/share/vulkan/icd.d
nvidia_icd.x86_64.json
```
See also https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/nvidia.nix#L28-L32
