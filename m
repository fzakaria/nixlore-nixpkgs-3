From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: include 5.6 fixes
Date: Thu, 21 May 2020 22:00:35 +0000
Message-ID: <88552.rc428939777@nixpkgs.nixlore.dev>
In-Reply-To: <88552.patch.027908357f35@nixpkgs.nixlore.dev>
References: <88552@nixpkgs.nixlore.dev> <88552.patch.027908357f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88552#discussion_r428939777
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
> @@ -16,6 +18,22 @@ in stdenv.mkDerivation {
> [...]
> +      sha256 = "0rxjqzr8c5ajlk8wrhgjc1qp1934qiriqdi0qxsnk4gj5ibbk4d5";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/openafs/openafs/commit/355ea43f0d1b7feae1b3af58bc33af12838db7c3.patch";
> +      sha256 = "1f9xn8ql6vnxglpj3dvi30sj8vkncazjab2rc13hbw48nvsvcnhm";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/Mic92/openafs/commit/f7ee87688f6eb4330fb47f3080259e75800312e8.patch";

Is that different from https://github.com/openafs/openafs/commit/17d38e31e6f2e237a7fb4dfb46841060296310b6.patch?
