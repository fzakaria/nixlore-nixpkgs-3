From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Mon, 09 Sep 2019 08:58:19 +0000
Message-ID: <66601.rc322131742@nixpkgs.nixlore.dev>
In-Reply-To: <66601.patch.d48ed3b9e55b@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.patch.d48ed3b9e55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r322131742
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

@eadwu It looks like an issue after recent rebase (due PR #68024). I think with old drivers it will create nvidia_icd.json from template with full path to libGLX_nvidia and in second pass (due "-e nvidia_icd.json") it will process that file once again leading to "/nix/hash/lib/nix/hash/lib/libGLX_nvidia.so". We need `elif` here and also add install step to `nvidia_icd.json.template`
