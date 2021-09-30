From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Thu, 30 Sep 2021 08:31:06 +0000
Message-ID: <59999.rc719180447@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r719180447
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
> @@ -1,73 +1,146 @@
> [...]
> +      mv "$unpackDir" "$out"
> +    '';
>    };
>  
> -  sourceRoot = ".";
> +  nativeBuildInputs = [
> +    pkgsBuildHost.canonicalize-jars-hook
> +    pkgsBuildHost.pkg-config

Why do you need to use `pkgsBuildHost`?
