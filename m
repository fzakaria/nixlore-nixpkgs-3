From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Mon, 21 Dec 2026 09:44:33 +0000
Message-ID: <604374.rc4999360337@nixpkgs.nixlore.dev>
In-Reply-To: <604374.patch.50dead8958b5@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.patch.50dead8958b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r4999360337
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221094433.L-HRihyuBBRLAfW5id_wWyMF72OPczKRreWs1RRYNBA@z>

> diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
> @@ -66,13 +67,16 @@ buildDotnetModule {
> [...]
> -      ln -s -- "$ffprobe" "$out/lib/radarr/ffprobe"
> +      rm -- "$dotnetInstallPath"/ffprobe
> +      ln -s -- "$ffprobe" "$dotnetInstallPath"/ffprobe
>      ''
>      + ''
> -      cp -a -- _output/UI "$out/lib/radarr/UI"
> +      cp -a -- _output/UI "$dotnetInstallPath"/UI
> +      cp -- ${finalAttrs.passthru.package_info} "$dotnetInstallPath"/../package_info

Again the same difference with installPath and dotnetInstallPath
