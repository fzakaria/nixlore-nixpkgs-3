From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6-14
Date: Sun, 23 Feb 2020 18:35:31 +0000
Message-ID: <77866.rc383027774@nixpkgs.nixlore.dev>
In-Reply-To: <77866.patch.a23dd5062040@nixpkgs.nixlore.dev>
References: <77866@nixpkgs.nixlore.dev> <77866.patch.a23dd5062040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77866#discussion_r383027774
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/hfsutils/default.nix b/pkgs/tools/filesystems/hfsutils/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    })
> +  ];
> +
> +  sourceRoot = "${pname}-${baseversion}";
> +
> +  # Apply patches from debian
> +  prePatch = ''
> +    for p in $(cat ../debian/patches/series); do

Isn't it possible to use the `patches` attribute instead of this?
