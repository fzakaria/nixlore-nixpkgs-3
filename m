From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Mon, 29 May 2017 12:05:07 +0000
Message-ID: <25980.rc118922945@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r118922945
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/functions.nix b/pkgs/development/ruby-modules/bundler-env/functions.nix
> @@ -0,0 +1,53 @@
> [...]
> +        "${confFiles}/Gemfile" \
> +        "$out/${ruby.gemPath}" \
> +        "${bundler}/${ruby.gemPath}" \
> +        ${lib.escapeShellArg binPaths} \
> +        ${lib.escapeShellArg groups}
> +    '';
> +
> +  pathDerivation = { gemName, version, path, ...  }:

Tell me if I misunderstood the purpose of this function.

When a gem is specified by path, all the files in the repo get copied into a derivation with the Gemfile. Now it would be a shame to make another copy of the gem into a new derivation. So instead this function is returned which pretends to be a derivation output but actually points into the other derivation. path would be something like `/nix/store/...-foobar/vendor/gems/mygem`.
