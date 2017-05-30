From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google compute image
Date: Tue, 30 May 2017 07:04:57 +0000
Message-ID: <26214.rc119024191@nixpkgs.nixlore.dev>
In-Reply-To: <26214.patch.812346c9c9d3@nixpkgs.nixlore.dev>
References: <26214@nixpkgs.nixlore.dev> <26214.patch.812346c9c9d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26214#discussion_r119024191
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "compute-image-packages";
> +    rev = version;
> +    sha256 = "1qxyj3lj9in6m8yi6y6wcmc3662h9z4qax07v97rdnay99mxdv68";
> +  };
> +
> +  patches = [ ./0001-allow-nologin-other-paths.patch ];
> +
> +  patchPhase = ''

use `postPatch`, otherwise your `patches` is ignored because you define a new `patchPhase`.
