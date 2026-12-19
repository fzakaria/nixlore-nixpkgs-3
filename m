From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Sat, 19 Dec 2026 05:41:42 +0000
Message-ID: <604374.rc4986439870@nixpkgs.nixlore.dev>
In-Reply-To: <604374.patch.efa7430de0e9@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.patch.efa7430de0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r4986439870
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219054142.3sAsl_8OxiIju1yPbRo8Jh5uGENkfIIsTKO6fH_mEtc@z>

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

```suggestion
      passthru.package_info = (formats.keyValue { }).generate "${finalAttrs.pname}-package_info" {
        PackageAuthor = "[NixOS](https://nixos.org)";
        PackageVersion = finalAttrs.version;
        UpdateMethod = "External";
        UpdateMethodMessage = "Prowlarr is managed by Nix. Update it through your system configuration.";
      };
```
I think this should be moved out of the let binding and over to `passthru.package_info` like it is in `lidarr`/`whisparr`, so that it can be overridden by users.

I also personally think that it's cleaner to use `(formats.keyValue { }).generate` and pass a real nix attribute set, rather than the string version. If you disagree, I still think directly using `writeText` instead of `writers.writeText` is cleaner.

Also, it's a nit, but I think it's better to give each of these their own unique name like `"${finalAttrs.pname}-package_info"` instead of all of them having the same name like `"package_info"`.
