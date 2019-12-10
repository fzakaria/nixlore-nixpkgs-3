From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Tue, 10 Dec 2019 07:23:58 +0000
Message-ID: <75047.rc355876264@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc355835669@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc355835669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r355876264
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
> @@ -58,13 +67,40 @@ in {
> [...]
> +    ];
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      mkdir -p $out/share/trilium-server
> +
> +      cp -r ./* $out/share/trilium-server
> +      cat > $out/bin/trilium-server <<EOF

Moved to `postFixup`. 
I thought about using `pkgs.writeScript` but in the end the result would be more complex I believe. In the end, the service does not need either, it could just as well run `node` directly so this is mostly about user convenience. Providing an extra derivation that generated the executable script seems counter-intuitive for that.
