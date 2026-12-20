From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rimstack: 1.1.0 -> 1.2.1
Date: Sun, 20 Dec 2026 21:59:39 +0000
Message-ID: <605222.rc4995218384@nixpkgs.nixlore.dev>
In-Reply-To: <605222.patch.9ba765d841e9@nixpkgs.nixlore.dev>
References: <605222@nixpkgs.nixlore.dev> <605222.patch.9ba765d841e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605222#discussion_r4995218384
X-GitHub-Login: Adda0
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

The list of skipped tests is quite long. Should we disable tests or some test groups altogether?
