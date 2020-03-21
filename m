From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable nvidia-optical-flow-sdk when building opencv4 with cuda
Date: Sat, 21 Mar 2020 08:29:36 +0000
Message-ID: <81922.rc395973796@nixpkgs.nixlore.dev>
In-Reply-To: <81922.rc395973484@nixpkgs.nixlore.dev>
References: <81922@nixpkgs.nixlore.dev> <81922.rc395973484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81922#discussion_r395973796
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

Edited to add the comment for in case we add unfree stuff to the SDK.
