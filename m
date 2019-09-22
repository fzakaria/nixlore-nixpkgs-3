From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: Simplify custom build process
Date: Sun, 22 Sep 2019 18:01:27 +0000
Message-ID: <69219.rc326912705@nixpkgs.nixlore.dev>
In-Reply-To: <69219.rc326893763@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev> <69219.rc326893763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219#discussion_r326912705
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -1,83 +1,60 @@
> [...]
> -    ${optionalString (set != null) ''mv "$configPath" private-build-plans.toml''}
> -    ${optionalString (extraParameters != null) ''cat "$extraParametersPath" >> parameters.toml''}
> +    runHook preConfigure
> +    ${lib.optionalString (privateBuildPlan != null) ''
> +      remarshal -i "$privateBuildPlanJSONPath" -o private-build-plans.toml -if json -of toml
> +    ''}
> +    ${lib.optionalString (extraParameters != null) ''
> +      remarshal -i "$extraParametersJSONPath" -o parameters.toml -if json -of toml

Good point, I'll have it append instead.
