From: "rohan879" <rohan879@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-ide: init at 1.4.326
Date: Wed, 11 Nov 2026 16:10:50 +0000
Message-ID: <585502.rc4540270270@nixpkgs.nixlore.dev>
In-Reply-To: <585502.rc4533843854@nixpkgs.nixlore.dev>
References: <585502@nixpkgs.nixlore.dev> <585502.rc4533843854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585502#discussion_r4540270270
X-GitHub-Login: rohan879
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111161050.Ic-bZrHcEwZ9VHIY-VpGPco_qxvpwnwo9sHyXm8FxNY@z>

> diff --git a/pkgs/by-name/or/orca-ide/package.nix b/pkgs/by-name/or/orca-ide/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +        attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +      arch = selectSystem {
> +        x86_64-linux = "amd64";
> +        aarch64-linux = "arm64";
> +      };
> +    in
> +    fetchurl {
> +      url = "https://github.com/stablyai/orca/releases/download/v${finalAttrs.version}/orca-ide_${finalAttrs.version}_${arch}.deb";

It is possible (the AUR has a source build), but it needs a lot of patching of upstream's build, and it would still use the prebuilt orcad builds for SSH hosts and binaries like ripgrep, so it would only be partly from source.

Upstream also releases almost every day, and it often changes the electron-builder config, which a source build has to patch.  With the .deb, an update only needs two new hashes, so I kept this as a repackage for now.
