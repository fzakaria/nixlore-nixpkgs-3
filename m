From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Sat, 08 Sep 2018 18:37:11 +0000
Message-ID: <46365.rc216137753@nixpkgs.nixlore.dev>
In-Reply-To: <46365.patch.0f760506be44@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev> <46365.patch.0f760506be44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#discussion_r216137753
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quilter/default.nix b/pkgs/applications/editors/quilter/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      sha256 = "1wnq3div72bacxcvviqr2c6c8nhmlqrqz33j645sfmvyihik5qb7";
> +    })
> +    # I should upstream this
> +    ./post-install.patch
> +  ];
> +
> +  postPatch = ''
> +    chmod +x ./meson/post_install.py

No need to prepend `./` to paths, unless you want to execute them. (And it would not be needed anyway, since the path already contains a slash.)
