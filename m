From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fira-code-symbols: 20160811 -> 20191205
Date: Tue, 05 May 2020 12:57:16 +0000
Message-ID: <75034.rc420087204@nixpkgs.nixlore.dev>
In-Reply-To: <75034.patch.bffeb3c859a6@nixpkgs.nixlore.dev>
References: <75034@nixpkgs.nixlore.dev> <75034.patch.bffeb3c859a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75034#discussion_r420087204
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-code/symbols.nix b/pkgs/data/fonts/fira-code/symbols.nix
> @@ -1,26 +1,36 @@
> [...]
> +{ stdenv, fira-code, python3, fontforge }:
>  
> -fetchzip {
> -  name = "fira-code-symbols-20160811";
> +let pythonEnv = python3.withPackages (p: [ p.fontforge ]);
> +in stdenv.mkDerivation {
> +  name = "fira-code-symbols-20191205";
> +  # https://gist.github.com/xieve/d5a01cc59896c3973cb16df9ba8d30d4

Can you add a few words of detail to this gist link? What the script does, that the script is from this link, etc.
