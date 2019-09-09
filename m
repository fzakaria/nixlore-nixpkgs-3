From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Mon, 09 Sep 2019 09:03:33 +0000
Message-ID: <66601.rc322133949@nixpkgs.nixlore.dev>
In-Reply-To: <66601.rc322131742@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.rc322131742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r322133949
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -66,11 +66,19 @@ installPhase() {
>              sed "s#__NV_VK_ICD__#$i/lib/libGLX_nvidia.so#" nvidia_icd.json.template > nvidia_icd.json
>          fi
>          if [ -e nvidia_icd.json ]; then
> -            install -Dm644 nvidia_icd.json $i/share/vulkan/icd.d/nvidia.json
> +            sed -E "s#(libGLX_nvidia)#$i/lib/\\1#" nvidia_icd.json > nvidia_icd.json.fixed

Also I don't understand why in #68024 in case of 435 driver they don't put full path to libGLX_nvidia in `nvidia_icd.json`
