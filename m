From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Thu, 02 Aug 2018 21:49:19 +0000
Message-ID: <44367.rc207385731@nixpkgs.nixlore.dev>
In-Reply-To: <44367.rc207289784@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev> <44367.rc207289784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#discussion_r207385731
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -92,11 +94,14 @@ let
>  
>      postPatch = "cd ./libraries/libapparmor";
>      # https://gitlab.com/apparmor/apparmor/issues/1
> -    configureFlags = stdenv.lib.optionalString (!stdenv.isCross) "--with-python --with-perl";
> +    configureFlags = [
> +      (stdenv.lib.withFeature withPerl "perl")

I figured since `enableFeature` exists, it's OK, but happy to bring in more people. @aneeshusa was pushing for things like this.
