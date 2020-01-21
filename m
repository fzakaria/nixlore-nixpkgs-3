From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 21 Jan 2020 05:43:53 +0000
Message-ID: <76653.rc368819689@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r368819689
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-categories/default.nix b/pkgs/development/libraries/agda/agda-categories/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputsAgda = [ standard-library ];
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;
> +    description = "A new Categories library";
> +    license = licenses.bsd3;
> +    platforms = platforms.unix;
> +    hydraPlatforms = [];

Consider adding a brief explanation of why this package should be excluded from Hydra (and thus excluded from release testing).
