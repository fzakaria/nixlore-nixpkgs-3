From: "tomhesse" <tomhesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Sat, 19 Dec 2026 08:57:35 +0000
Message-ID: <604374.rc4987104576@nixpkgs.nixlore.dev>
In-Reply-To: <604374.rc4986470715@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.rc4986470715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r4987104576
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
> @@ -63,9 +63,21 @@ buildDotnetModule {
> [...]
> +        PackageAuthor=[NixOS](https://nixos.org)
> +        UpdateMethod=External
> +        UpdateMethodMessage=Prowlarr is managed by Nix. Update it through your system configuration.
> +      '';
> +    in
> +    ''
> +      cp -a -- _output/UI "$out/lib/prowlarr/bin/UI"
> +      ln -s ${packageInfo} $out/lib/prowlarr/package_info

The paths now use `$dotnetInstallPath` and the `package_info` gets copied with `cp --` as requested. I also moved the `ffprobe` lines for Radarr and Sonarr to `$dotnetInstallPath`.
