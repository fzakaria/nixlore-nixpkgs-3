From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sat, 25 Sep 2021 16:50:29 +0000
Message-ID: <59999.rc716070278@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r716070278
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
> @@ -1,43 +1,57 @@
> [...]
> +      mv "$out/src.zip" "$renamed"
> +      unpackFile "$renamed"
> +      rm -r "$out"
>  
> -  nativeBuildInputs = [ canonicalize-jars-hook unzip pkg-config ];
> +      mv "$unpackDir" "$out"
> +    '';
> +  };

Why is this needed? Maybe it should be commented?
