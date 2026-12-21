From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Mon, 21 Dec 2026 09:43:41 +0000
Message-ID: <604374.rc4999351728@nixpkgs.nixlore.dev>
In-Reply-To: <604374.patch.0ac35f1d2a19@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.patch.0ac35f1d2a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r4999351728
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221094341.8MLK5bS-yWiOkCgL3KU-HMDGHtz3L4j06Vq-fTFxcsQ@z>

> diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
> @@ -63,8 +64,11 @@ buildDotnetModule {
> [...]
>    '';
> +  installPath = "${placeholder "out"}/lib/prowlarr/bin";
> +
>    postInstall = ''
> -    cp -a -- _output/UI "$out/lib/prowlarr/UI"
> +    cp -a -- _output/UI "$dotnetInstallPath"/UI
> +    cp -- ${finalAttrs.passthru.package_info} "$dotnetInstallPath"/../package_info
>    '';

You define installPath but then use dotnetInstallPath which is a different folder, why ?
