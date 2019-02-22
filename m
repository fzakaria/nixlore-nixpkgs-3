From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccStdenvNoLibs, clangStdenvNoLibs: Init; libgcc: Use gccStdenvNoLibs
Date: Fri, 22 Feb 2019 21:00:30 +0000
Message-ID: <56219.rc259508473@nixpkgs.nixlore.dev>
In-Reply-To: <56219.rc259491628@nixpkgs.nixlore.dev>
References: <56219@nixpkgs.nixlore.dev> <56219.rc259491628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56219#discussion_r259508473
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -51,6 +51,11 @@ in
>        lib.mapNullable (rs: rs ++ [ bintools ]) (stdenv.allowedRequisites or null);
>    };
>  
> +  stdenvNoLibs = mkStdenvNoLibs stdenv;
> +
> +  gccStdenvNoLibs = mkStdenvNoLibs gccStdenv;
> +  clangStdenvNoLibs = mkStdenvNoLibs clangStdenv;

I would leave that as is, with your #55750 redefining that properly :). (e.g. there should be a `clangStdenvNoLibs` per LLVM, with this picking the default one.)
