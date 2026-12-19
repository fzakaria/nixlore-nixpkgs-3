From: "tomhesse" <tomhesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Sat, 19 Dec 2026 08:56:16 +0000
Message-ID: <604374.rc4987100405@nixpkgs.nixlore.dev>
In-Reply-To: <604374.rc4986439870@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.rc4986439870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r4987100405
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
> @@ -63,9 +63,21 @@ buildDotnetModule {
> [...]
> +  postInstall =
> +    let
> +      packageInfo = writers.writeText "package_info" ''
> +        PackageVersion=${version}
> +        PackageAuthor=[NixOS](https://nixos.org)
> +        UpdateMethod=External
> +        UpdateMethodMessage=Prowlarr is managed by Nix. Update it through your system configuration.
> +      '';

The package_info now lives in `passthru.package_info` and uses `(formats.keyValue { }).generate` with each file getting its own name.
