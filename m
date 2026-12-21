From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stencila: init at 2.19.0
Date: Mon, 21 Dec 2026 19:19:47 +0000
Message-ID: <605578.rc5006597336@nixpkgs.nixlore.dev>
In-Reply-To: <605578.patch.16122a2959fb@nixpkgs.nixlore.dev>
References: <605578@nixpkgs.nixlore.dev> <605578.patch.16122a2959fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605578#discussion_r5006597336
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stencila/package.nix b/pkgs/by-name/st/stencila/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    HOME=$TMPDIR $out/bin/stencila --version
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };

`--subpackage=webDist` here?
