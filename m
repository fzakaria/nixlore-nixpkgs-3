From: "SimplyMao" <SimplyMao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 26.04 -> 26.12
Date: Tue, 29 Dec 2026 14:21:05 +0000
Message-ID: <608936.rc5086890396@nixpkgs.nixlore.dev>
In-Reply-To: <608936.patch.e3f4fdb6aba3@nixpkgs.nixlore.dev>
References: <608936@nixpkgs.nixlore.dev> <608936.patch.e3f4fdb6aba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608936#discussion_r5086890396
X-GitHub-Login: SimplyMao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229142105.Kl3IEAoBXwilFor1cut6Pf41sNBmqLI24oCILPZ4wXI@z>

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -77,11 +77,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      ++ lib.optional withSystemd "systemd";
>    buildNoDefaultFeatures = true;
>  
> +  desktopItems = [ "${finalAttrs.src}/resources/rs.bxt.niri.desktop" ];

share/applications/rs.bxt.niri.desktop is missing from the output. desktopItems needs copyDesktopItems in nativeBuildInputs.
