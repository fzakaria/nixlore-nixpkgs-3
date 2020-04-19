From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openarena: add community map pack
Date: Sun, 19 Apr 2020 15:04:38 +0000
Message-ID: <84868.rc410924464@nixpkgs.nixlore.dev>
In-Reply-To: <84868.patch.8d7d936affaf@nixpkgs.nixlore.dev>
References: <84868@nixpkgs.nixlore.dev> <84868.patch.8d7d936affaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84868#discussion_r410924464
X-GitHub-Login: tomfitzhenry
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

TODO: Delete sources/ which is ~70% of the unzipped space.
