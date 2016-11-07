From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vim fixes
Date: Mon, 07 Nov 2016 17:00:07 +0000
Message-ID: <20237.rc86818993@nixpkgs.nixlore.dev>
In-Reply-To: <20237.patch.996d8ddd9907@nixpkgs.nixlore.dev>
References: <20237@nixpkgs.nixlore.dev> <20237.patch.996d8ddd9907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20237#discussion_r86818993
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
> @@ -167,15 +163,14 @@ composableDerivation {
>  
>    postInstall = stdenv.lib.optionalString stdenv.isLinux ''
>      rpath=`patchelf --print-rpath $out/bin/vim`;
> -    for i in $nativeBuildInputs; do
> -      echo adding $i/lib
> -      rpath=$rpath:$i/lib
> +    for i in ${builtins.toString (map lib.getLib buildInputs)}; do

This could all be done cleaner in nix level, no?

```
rpath=$rpath:${lib.makeLibraryPath buildInputs)}
```
