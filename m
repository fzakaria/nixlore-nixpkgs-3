From: "tomhesse" <tomhesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Mon, 21 Dec 2026 16:34:47 +0000
Message-ID: <604374.rc5004550432@nixpkgs.nixlore.dev>
In-Reply-To: <604374.rc4999351728@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.rc4999351728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r5004550432
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Hi Paul, as Connor already mentioned, they are the same folder; see https://github.com/NixOS/nixpkgs/blob/d8398ecd0fc7f7e5708ee11634ae38566714f859/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L108. The pattern follows the one in https://github.com/NixOS/nixpkgs/blob/b25b762bd1d53c979908fade2e386f9d833eedf5/pkgs/by-name/li/lidarr/package.nix#L41-L45. The VM tests in [my nixpkgs-review run](https://github.com/NixOS/nixpkgs/pull/604374#issuecomment-7864606337) prove that the `package_info` gets picked up correctly.
