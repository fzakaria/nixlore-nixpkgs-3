From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: modernize
Date: Wed, 23 Dec 2026 15:41:18 +0000
Message-ID: <605373.rc5034842660@nixpkgs.nixlore.dev>
In-Reply-To: <605373.rc5034729811@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev> <605373.rc5034729811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373#discussion_r5034842660
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/varscan/package.nix b/pkgs/by-name/va/varscan/package.nix
> @@ -38,7 +45,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/dkoboldt/varscan";
>      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
>      maintainers = with lib.maintainers; [ jbedo ];
> +    mainProgram = "varscan";

generally we like to set it for the purposes of `lib.getExe`
