From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add skypeforlinux beta (new)
Date: Mon, 24 Apr 2017 19:58:51 +0000
Message-ID: <25155.rc113041435@nixpkgs.nixlore.dev>
In-Reply-To: <25155.rc112840408@nixpkgs.nixlore.dev>
References: <25155@nixpkgs.nixlore.dev> <25155.rc112840408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25155#discussion_r113041435
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    rm -rf $out/opt $out/usr
> +
> +    # Otherwise it looks "suspicious"
> +    chmod -R g-w $out
> +
> +    for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
> +      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
> +      patchelf --set-rpath ${rpath}:$out/share/skypeforlinux $file || true

@Mic92  I have added `postFixup` phase. I'm new to nix so could have done something stupid. Please review the new changes. Thnx
