From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire-ml: init at 0.1.0
Date: Wed, 23 Oct 2019 19:34:39 +0000
Message-ID: <71513.rc338238901@nixpkgs.nixlore.dev>
In-Reply-To: <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
References: <71513@nixpkgs.nixlore.dev> <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71513#discussion_r338238901
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire-ml/default.nix b/pkgs/development/libraries/arrayfire-ml/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    mkdir -p $out/lib
> +    mkdir -p $out/LICENSES
> +    mkdir -p $out/share
> +
> +    cp libafml.so* $out/lib/.
> +    cp -r ${src}/include $out/.
> +    cp ${src}/LICENSE $out/LICENSES/BSD\ 3-Clause.txt
> +    cp -r ${src}/examples $out/share/.

you don't need to reference ${src} here, it's automatically extracted to the current working directory
