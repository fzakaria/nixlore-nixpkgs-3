From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: 3.6.2 -> 3.8.0
Date: Sun, 16 Jun 2019 01:18:25 +0000
Message-ID: <63180.rc294064126@nixpkgs.nixlore.dev>
In-Reply-To: <63180.patch.5141948ba9ad@nixpkgs.nixlore.dev>
References: <63180@nixpkgs.nixlore.dev> <63180.patch.5141948ba9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63180#discussion_r294064126
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gthumb/default.nix b/pkgs/applications/graphics/gthumb/default.nix
> @@ -1,31 +1,83 @@
> [...]
> -  enableParallelBuilding = true;
> -
> -  configureFlags = [
> -    "--enable-libchamplain"
> -  ];
> +  postPatch = ''
> +    chmod +x gthumb/make-gthumb-h.py
> +    patchShebangs .

Could you be more specific here? I am still not sure how `patchShebangs` works with regards to cross-compilation but I assume patching just build-time scripts will be safer.
