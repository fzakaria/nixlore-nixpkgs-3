From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Tue, 10 Dec 2019 07:19:57 +0000
Message-ID: <75047.rc355875178@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc355831789@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc355831789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r355875178
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
> @@ -101,6 +102,9 @@ in {
>        exec ./node/bin/node src/www
>        EOF
>        chmod a+x $out/bin/trilium-server
> +
> +      cd $out/share/trilium-server
> +      patch -p1 < "${ ./0001-Use-console-logger-instead-of-rolling-files.patch }"

Done
