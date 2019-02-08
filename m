From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 08 Feb 2019 07:25:27 +0000
Message-ID: <51733.rc254974599@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r254974599
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/default.nix b/pkgs/applications/virtualization/nvidia-docker/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    substituteInPlace $out/etc/config.toml --replace "@glibcbin@" ${glibc.bin}
> +  '';
> +
> +  meta = {
> +    homepage = https://github.com/NVIDIA/nvidia-docker;
> +    description = "NVIDIA container runtime for Docker";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;

Can you restrict this to `x86_64-linux` I don't think it would work/make sense on aarch64?
