From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix vulkan icd filename
Date: Tue, 05 May 2020 17:06:31 +0000
Message-ID: <86834.rc420268800@nixpkgs.nixlore.dev>
In-Reply-To: <86834.rc420034703@nixpkgs.nixlore.dev>
References: <86834@nixpkgs.nixlore.dev> <86834.rc420034703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86834#discussion_r420268800
X-GitHub-Login: eadwu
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

Updated as per https://github.com/NixOS/nixpkgs/issues/86620#issuecomment-624180239

Though if it isn't ideal, I'll change it again.

The conditional scheme should work fine, since the only way to get the non-bundled version is from building from i686 platform I believe. Though using `i686bundled` might be preferred?
