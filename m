From: "neolouker" <neolouker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rimstack: 1.1.0 -> 1.2.1
Date: Mon, 21 Dec 2026 15:41:25 +0000
Message-ID: <605222.rc5003747470@nixpkgs.nixlore.dev>
In-Reply-To: <605222.rc4995218384@nixpkgs.nixlore.dev>
References: <605222@nixpkgs.nixlore.dev> <605222.rc4995218384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605222#discussion_r5003747470
X-GitHub-Login: neolouker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimstack/package.nix b/pkgs/by-name/ri/rimstack/package.nix
> @@ -4,62 +4,95 @@
> [...]
>  
> -  nativeCheckInputs = [ git ];
> +  preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    patchShebangs --build tools/fixture-game.sh tools/fixture-downloads.sh
> +    export FONTCONFIG_FILE="${makeFontsConf { fontDirectories = [ dejavu_fonts ]; }}"
> +  '';
>  
>    checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [

Good idea! I'll keep this in mind when updating to the next release.
