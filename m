From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-direnv: init at 1.0.0
Date: Sun, 10 May 2020 18:39:01 +0000
Message-ID: <87475.rc422682788@nixpkgs.nixlore.dev>
In-Reply-To: <87475.patch.886f9fc37e96@nixpkgs.nixlore.dev>
References: <87475@nixpkgs.nixlore.dev> <87475.patch.886f9fc37e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87475#discussion_r422682788
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace direnvrc \
> +      --replace "grep" "${gnugrep}/bin/grep" \
> +      --replace "nix-shell" "${nix}/bin/nix-shell" \
> +      --replace "nix-instantiate" "${nix}/bin/nix-instantiate"
> +  '';
> +
> +  installPhase = ''

Hm, technically the installPhase needs `runHook preInstall` and `runHook postInstall`.
