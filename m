From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Thu, 02 Aug 2018 20:22:55 +0000
Message-ID: <44367.rc207360925@nixpkgs.nixlore.dev>
In-Reply-To: <44367.rc207289784@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev> <44367.rc207289784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#discussion_r207360925
X-GitHub-Login: dezgeg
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

I think it probably should be asked from the community whether it's desirable to do this.
