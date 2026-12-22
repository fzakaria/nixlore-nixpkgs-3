From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stencila: init at 2.19.0
Date: Tue, 22 Dec 2026 06:57:13 +0000
Message-ID: <605578.rc5012889714@nixpkgs.nixlore.dev>
In-Reply-To: <605578.rc5005089093@nixpkgs.nixlore.dev>
References: <605578@nixpkgs.nixlore.dev> <605578.rc5005089093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605578#discussion_r5012889714
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stencila/package.nix b/pkgs/by-name/st/stencila/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    HOME=$TMPDIR $out/bin/stencila --version
> +    runHook postInstallCheck
> +  '';

Done. `HOME` isn't needed.
