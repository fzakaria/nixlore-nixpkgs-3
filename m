From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Remove pkg/obj directory from the build outputs.
Date: Mon, 24 Sep 2018 10:26:44 +0000
Message-ID: <47260.rc219789923@nixpkgs.nixlore.dev>
In-Reply-To: <47260.patch.cdeb26ee769b@nixpkgs.nixlore.dev>
References: <47260@nixpkgs.nixlore.dev> <47260.patch.cdeb26ee769b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47260#discussion_r219789923
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -178,6 +178,7 @@ stdenv.mkDerivation rec {
>  
>    preFixup = ''
>      rm -r $out/share/go/pkg/bootstrap
> +    rm -r $out/share/go/pkg/obj

But does not then everybody has to recompile the standardlibary on their own?
