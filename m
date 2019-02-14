From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 14 Feb 2019 19:28:42 +0000
Message-ID: <51733.rc256978416@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r256978416
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/libnvc.nix b/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "NVIDIA";
> +    repo = "libnvidia-container";
> +    rev = "v1.0.0";
> +    sha256 = "1ws6mfsbgxhzlb5w1r8qqg2arvxkr21n59i4cqsyz3h5jsqsflbw";
> +  };
> +
> +  nvidia-modprobe = fetchurl {
> +    url = "https://github.com/NVIDIA/nvidia-modprobe/archive/396.51.tar.gz";

No need to define this as an attribute to `mkDerivation`, define this in the `let in` above instead.
