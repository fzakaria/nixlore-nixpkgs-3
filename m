From: "JohannesKleine" <JohannesKleine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edn-c: init at 1.12.2
Date: Fri, 11 Dec 2026 09:45:02 +0000
Message-ID: <597937.rc4885949814@nixpkgs.nixlore.dev>
In-Reply-To: <597937.patch.58011739c5d8@nixpkgs.nixlore.dev>
References: <597937@nixpkgs.nixlore.dev> <597937.patch.58011739c5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597937#discussion_r4885949814
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211094502.viPln4h5YR7TPzJqQQzC9hkmN9CG9iDQb0YY8YSmclk@z>

> diff --git a/pkgs/by-name/ed/edn-c/package.nix b/pkgs/by-name/ed/edn-c/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  passthru.tests = {
> +    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +  };
> +
> +  meta = {
> +    description = "Fast, zero-copy EDN (Extensible Data Notation) reader and writer written in C11 with SIMD acceleration";

homepage = "https://github.com/DotFox/edn.c";
changelog = "https://github.com/DotFox/edn.c/releases/tag/v${finalAttrs.version}"; #did not find a release, so for now the first line should be in there
