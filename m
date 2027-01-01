From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Fri, 01 Jan 2027 15:37:11 +0000
Message-ID: <604374.rc5117349693@nixpkgs.nixlore.dev>
In-Reply-To: <604374.patch.0ac35f1d2a19@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.patch.0ac35f1d2a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r5117349693
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101153711.S7T_VCeDyxfvSMIQ7mz3Bp7CC_gzHy5wqcIlXRcfY9Y@z>

> diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
> @@ -141,6 +145,13 @@ buildDotnetModule {
> [...]
>  
>    passthru = {
> +    package_info = (formats.keyValue { }).generate "${finalAttrs.pname}-package_info" {
> +      PackageAuthor = "[NixOS](https://nixos.org)";
> +      PackageVersion = finalAttrs.version;
> +      UpdateMethod = "External";
> +      UpdateMethodMessage = "Prowlarr is managed by Nix. Update it through your system configuration.";
> +    };

Why is this in passthru?
I don't really see a reason to expose that
