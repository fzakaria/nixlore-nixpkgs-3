From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stencila: init at 2.19.0
Date: Mon, 21 Dec 2026 17:15:39 +0000
Message-ID: <605578.rc5005089093@nixpkgs.nixlore.dev>
In-Reply-To: <605578.patch.7145e497817d@nixpkgs.nixlore.dev>
References: <605578@nixpkgs.nixlore.dev> <605578.patch.7145e497817d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605578#discussion_r5005089093
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221171539.SRDajUmjq71GeGD-B9ydOe1V4-fqfMJ-8XTIyR63y6w@z>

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

Please use versionCheckHook with `versionCheckKeepEnvironment` here.

Eg. https://github.com/NixOS/nixpkgs/blob/4fbf1fd3dde0c91ced7f13d3243099c5cd40f965/pkgs/by-name/te/testkube/package.nix#L32-L38
