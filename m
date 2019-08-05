From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: init at unstable-2019-07-28
Date: Mon, 05 Aug 2019 10:33:01 +0000
Message-ID: <65567.rc310539291@nixpkgs.nixlore.dev>
In-Reply-To: <65567.patch.983c30f5ab3f@nixpkgs.nixlore.dev>
References: <65567@nixpkgs.nixlore.dev> <65567.patch.983c30f5ab3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65567#discussion_r310539291
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  # compilation will fail due to -Werror=format-security
> +  hardeningDisable = [ "format" ];
> +
> +  nativeBuildInputs = [ pkg-config cmake ];
> +  buildInputs = [ libsodium SDL2 SDL2_mixer SDL2_ttf ];
> +
> +  installPhase = ''

Please add `runHook preInstall` and `runHook postInstall` as the first and last line of `installPhase`.
