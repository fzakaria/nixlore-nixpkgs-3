From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Sat, 25 Apr 2020 13:33:50 +0000
Message-ID: <85862.rc415064121@nixpkgs.nixlore.dev>
In-Reply-To: <85862.patch.a19800fb48b5@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.patch.a19800fb48b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r415064121
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -96,16 +88,16 @@ stdenv.mkDerivation {
> [...]
> +  patches = singleton (substituteAll {
> +    src = ./nix-etag-1.15.4.patch;
> +    preInstall = ''
> +      export nixStoreDir="$NIX_STORE" nixStoreDirLen="''${#NIX_STORE}"
> +    '';
> +  }) ++ [
> +      ./nix-skip-check-logs-path.patch
> +    ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

This is concatenating two singleton lists; cleaner would be:

```nix
  patches = map fixPatch ([
    (substituteAll {
      src = ./nix-etag-1.15.4.patch;
      preInstall = ''
        export nixStoreDir="$NIX_STORE" nixStoreDirLen="''${#NIX_STORE}"
      '';
    }) 
    ./nix-skip-check-logs-path.patch
  ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
