From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Tue, 10 Dec 2019 09:04:28 +0000
Message-ID: <75047.rc355913847@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc355835669@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc355835669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r355913847
X-GitHub-Login: emmanuelrosa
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

Yes, that's true.

To sum it up, I like how you put this all together. It's all very clean, precise, and functional. And it's got tests!!!

Thank you, very much.
