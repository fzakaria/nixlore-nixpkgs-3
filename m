From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-utils: init at 4.10
Date: Tue, 03 Sep 2019 06:30:52 +0000
Message-ID: <67836.rc320107768@nixpkgs.nixlore.dev>
In-Reply-To: <67836.rc320074195@nixpkgs.nixlore.dev>
References: <67836@nixpkgs.nixlore.dev> <67836.rc320074195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67836#discussion_r320107768
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    src = fetchurl {
> +      url = "https://coreboot.org/releases/coreboot-${version}.tar.xz";
> +      sha256 = "1jsiz17afi2lqg1jv6lsl8s05w7vr7iwgg86y2qp369hcz6kcwfa";
> +    };
> +
> +    enableParallelBuilding = true;
> +
> +    prePatch = ''

Using preConfigure there will make it hard to use preConfigure in any of the specific derivations, like msrtool. I will change it to postPatch instead, so that patches for the coreboot-tree can be used.
