From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rappel: init at unstable-2019-07-08
Date: Sat, 07 Sep 2019 20:11:17 +0000
Message-ID: <68282.rc321981970@nixpkgs.nixlore.dev>
In-Reply-To: <68282.patch.77783268da5d@nixpkgs.nixlore.dev>
References: <68282@nixpkgs.nixlore.dev> <68282.patch.77783268da5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68282#discussion_r321981970
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/rappel/default.nix b/pkgs/development/misc/rappel/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ clang ];
> +
> +  makeFlags = "CC=clang";
> +
> +  installPhase = ''
> +    make
> +    cp -r bin $out/
> +  '';

Could you add `runHook preInstall` and `runHook postInstall` at the start and end of the `installPhase`?
