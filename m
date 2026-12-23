From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foundry: 1.8.6 -> 1.11.0
Date: Wed, 23 Dec 2026 21:47:34 +0000
Message-ID: <590855.rc5039009963@nixpkgs.nixlore.dev>
In-Reply-To: <590855.patch.322139445d60@nixpkgs.nixlore.dev>
References: <590855@nixpkgs.nixlore.dev> <590855.patch.322139445d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590855#discussion_r5039009963
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223214734.rPkeIozfjponJehkoCYcQp2yUT_dmuIQVoRoOV9U6Yg@z>

> diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
> @@ -56,7 +81,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    versionCheckProgram = "${placeholder "out"}/bin/forge";
>    doInstallCheck = true;
>  
> -  passthru.updateScript = nix-update-script { };
> +  # also updates tempoRev and the identity file hashes
> +  passthru.updateScript = ./update.sh;

Can be put back to how it was
