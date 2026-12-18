From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: 1.46.3 -> 1.46.5
Date: Fri, 18 Dec 2026 21:07:44 +0000
Message-ID: <603978.rc4983305720@nixpkgs.nixlore.dev>
In-Reply-To: <603978.rc4982745623@nixpkgs.nixlore.dev>
References: <603978@nixpkgs.nixlore.dev> <603978.rc4982745623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603978#discussion_r4983305720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -272,7 +272,7 @@ in
>  
>        # https://www.mediawiki.org/wiki/Compatibility#PHP
>        phpPackage = mkPackageOption pkgs "php" { } // {
> -        default = pkgs.php83.buildEnv {
> +        default = pkgs.php84.buildEnv {

Because dependencies in the composer json demand it which is not necessarily a problem when using the tarball from upstream, but when installing extensions with the composer.json with some custom code.
