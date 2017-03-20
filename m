From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reintroduce pijul (at 0.3.0)
Date: Mon, 20 Mar 2017 08:37:26 +0000
Message-ID: <24113.rc106850210@nixpkgs.nixlore.dev>
In-Reply-To: <24113.rc106848901@nixpkgs.nixlore.dev>
References: <24113@nixpkgs.nixlore.dev> <24113.rc106848901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24113#discussion_r106850210
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +with rustPlatform;
> +
> +buildRustPackage rec {
> +  name = "pijul-${version}";
> +  version = "0.3.0";
> +
> +  src = fetchurl {
> +    url = https://pijul.org/releases/pijul-0.3.tar.gz;

Then version should be 0.3 (without ending zero)
