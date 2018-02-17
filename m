From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apulse: 0.1.10 -> 0.1.11, add pressureaudio
Date: Sat, 17 Feb 2018 16:17:55 +0000
Message-ID: <35076.rc168925827@nixpkgs.nixlore.dev>
In-Reply-To: <35076.patch.2f4eb68241f3@nixpkgs.nixlore.dev>
References: <35076@nixpkgs.nixlore.dev> <35076.patch.2f4eb68241f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35076#discussion_r168925827
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/apulse/pressureaudio.nix b/pkgs/misc/apulse/pressureaudio.nix
> @@ -0,0 +1,81 @@
> [...]
> +    echo "Building zero lines of code."
> +  '';
> +
> +  installPhase = ''
> +    echo "Coping libraries."
> +    mkdir -p $out/lib
> +    ls ${apulse}/lib/apulse $out/lib
> +    cp -a ${apulse}/lib/apulse/* $out/lib/

Any reason for `cp -a` instead of `ln -s`?
