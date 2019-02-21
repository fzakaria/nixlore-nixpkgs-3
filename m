From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 21 Feb 2019 17:17:36 +0000
Message-ID: <51733.rc259029957@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r259029957
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/default.nix b/pkgs/applications/virtualization/nvidia-docker/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    patches = oldAttrs.patches ++ [ (fetchpatch {
> +      name = "ldconfig-patchelf.patch";
> +      url = "https://sourceware.org/bugzilla/attachment.cgi?id=11444";
> +      sha256 = "0nzzmq7pli37iyjrgcmvcy92piiwjybpw245ds7q43pbgdm7lc3s";
> +    })];
> +  });
> +
> +  libnvidia-container = callPackage (import ./libnvc.nix) { };

Same as just `callPackage ./libnvc.nix { }`
