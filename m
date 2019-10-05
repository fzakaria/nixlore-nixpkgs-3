From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 0.11.0 -> 0.14.0
Date: Sat, 05 Oct 2019 18:50:18 +0000
Message-ID: <70485.rc331757758@nixpkgs.nixlore.dev>
In-Reply-To: <70485.patch.5e225b7fd9f6@nixpkgs.nixlore.dev>
References: <70485@nixpkgs.nixlore.dev> <70485.patch.5e225b7fd9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70485#discussion_r331757758
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
> @@ -1,65 +1,62 @@
> [...]
> -    mv --no-clobber $out/lib64/pkgconfig/* $out/lib/pkgconfig
> -    rmdir $out/lib64/cmake $out/lib64/pkgconfig
> -    find $out/lib64
> -
> -    for file in $out/lib/pkgconfig/*; do
> -      sed -e 's,\''${prefix}//,/,g' -i $file
> -    done
> +    sed -e 's,https://github.com/nlohmann/json/releases/download/v3.4.0/json.hpp,file://${_nlohmann_json},' \

I explicitly picked the version referred in `cmake/DownloadNlohmannJson.cmake`, and not what's provided by the `nlohmann_json` attribute in nixpkgs to avoid version conflicts, if any.
