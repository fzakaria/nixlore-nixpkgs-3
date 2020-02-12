From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: Added libdbusmenu support
Date: Wed, 12 Feb 2020 15:12:46 +0000
Message-ID: <79889.rc378313532@nixpkgs.nixlore.dev>
In-Reply-To: <79889.patch.294bd6b38580@nixpkgs.nixlore.dev>
References: <79889@nixpkgs.nixlore.dev> <79889.patch.294bd6b38580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79889#discussion_r378313532
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -59,7 +59,7 @@ in
>  
>      buildInputs = (if stdenv.isDarwin
>        then [ unzip ]
> -      else [ gtk2 at-spi2-atk wrapGAppsHook ] ++ atomEnv.packages)
> +      else [ gtk2 at-spi2-atk libdbusmenu-gtk3 wrapGAppsHook ] ++ atomEnv.packages)

If it's only needed on `LD_LIBRARY_PATH` then this can be removed.
