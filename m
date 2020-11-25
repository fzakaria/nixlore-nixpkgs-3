From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openarena: add community map pack
Date: Wed, 25 Nov 2020 01:23:16 +0000
Message-ID: <84868.rc530047944@nixpkgs.nixlore.dev>
In-Reply-To: <84868.rc410924464@nixpkgs.nixlore.dev>
References: <84868@nixpkgs.nixlore.dev> <84868.rc410924464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84868#discussion_r530047944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openarena/default.nix b/pkgs/games/openarena/default.nix
> @@ -31,6 +38,9 @@ stdenv.mkDerivation {
>      makeWrapper "${gameDir}/openarena.${arch}" "$out/bin/openarena" \
>        --prefix LD_LIBRARY_PATH : "${libPath}"
>      makeWrapper "${gameDir}/oa_ded.${arch}" "$out/bin/oa_ded"
> +
> +    cd openarena-0.8.8
> +    unzip $communityMaps

I think this fits better into the unpackPhase.
