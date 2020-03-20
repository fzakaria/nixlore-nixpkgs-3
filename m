From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable nvidia-optical-flow-sdk when building opencv4 with cuda
Date: Fri, 20 Mar 2020 22:55:18 +0000
Message-ID: <81922.rc395923650@nixpkgs.nixlore.dev>
In-Reply-To: <81922.patch.41b012907d7e@nixpkgs.nixlore.dev>
References: <81922@nixpkgs.nixlore.dev> <81922.patch.41b012907d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81922#discussion_r395923650
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix b/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/include
> +    cp -R * $out/include
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Nvidia optical flow headers for computing the relative motion of pixels between images";
> +    homepage = https://developer.nvidia.com/opticalflow-sdk;

```suggestion
    homepage = "https://developer.nvidia.com/opticalflow-sdk";
```
