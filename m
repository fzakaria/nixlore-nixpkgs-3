From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 13 Jul 2020 14:16:57 +0000
Message-ID: <83021.rc453682517@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r453682517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    perlPackages.XMLParser ];
> +
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +  buildInputs = perlDeps;
> +  propagatedBuildInputs = perlDeps;
> +
> +  installPhase = ''
> +    cd gcstar

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`.
