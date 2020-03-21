From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable nvidia-optical-flow-sdk when building opencv4 with cuda
Date: Sat, 21 Mar 2020 08:24:37 +0000
Message-ID: <81922.rc395973484@nixpkgs.nixlore.dev>
In-Reply-To: <81922.patch.41b012907d7e@nixpkgs.nixlore.dev>
References: <81922@nixpkgs.nixlore.dev> <81922.patch.41b012907d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81922#discussion_r395973484
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix b/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mkdir -p $out/include
> +    cp -R * $out/include
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Nvidia optical flow headers for computing the relative motion of pixels between images";
> +    homepage = "https://developer.nvidia.com/opticalflow-sdk";
> +    license = licenses.unfree;

```suggestion
    license = licenses.bsd3; # applies to the header files only
```
https://github.com/NVIDIA/NVIDIAOpticalFlowSDK/blob/79c6cee80a2df9a196f20afd6b598a9810964c32/nvOpticalFlowCommon.h#L2-L26
https://github.com/NVIDIA/NVIDIAOpticalFlowSDK/blob/79c6cee80a2df9a196f20afd6b598a9810964c32/nvOpticalFlowCuda.h#L2-L26
