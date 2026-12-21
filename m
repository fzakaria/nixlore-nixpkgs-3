From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Mon, 21 Dec 2026 09:42:51 +0000
Message-ID: <604374.rc4999343001@nixpkgs.nixlore.dev>
In-Reply-To: <604374.patch.efa7430de0e9@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.patch.efa7430de0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r4999343001
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
> @@ -141,6 +145,13 @@ buildDotnetModule {
> [...]
>    passthru = {
> +    package_info = (formats.keyValue { }).generate "${finalAttrs.pname}-package_info" {
> +      PackageAuthor = "[NixOS](https://nixos.org)";
> +      PackageVersion = finalAttrs.version;
> +      UpdateMethod = "External";
> +      UpdateMethodMessage = "Prowlarr is managed by Nix. Update it through your system configuration.";
> +    };
> +

Why is this in passthru and not defined in the let block ? This isn't a standard practice.
