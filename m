From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Sun, 09 Dec 2018 09:53:36 +0000
Message-ID: <51733.rc240030310@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r240030310
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/default.nix b/pkgs/applications/virtualization/nvidia-docker/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  libnvidia-container = callPackage (import ./libnvc.nix) {
> +    inherit nvidia_x11;
> +  };
> +
> +  nvidia-container-runtime = fetchFromGitHub {
> +    owner = "NVIDIA";
> +    repo = "nvidia-container-runtime";
> +    rev = "95836f333576730bf0cc5f3e6580a30495034926";

Was it possible to stick to released versions? https://github.com/NVIDIA/nvidia-container-runtime/releases
