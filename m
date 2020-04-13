From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: init at 3.6.0
Date: Mon, 13 Apr 2020 20:14:13 +0000
Message-ID: <85157.rc407693625@nixpkgs.nixlore.dev>
In-Reply-To: <85157.rc407572944@nixpkgs.nixlore.dev>
References: <85157@nixpkgs.nixlore.dev> <85157.rc407572944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85157#discussion_r407693625
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomplate/default.nix b/pkgs/development/tools/gomplate/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    export buildFlagsArray+=(
> +      "-ldflags=
> +        -w -s
> +        -X ${goPackagePath}/v3/version.Version=${version}
> +        -X ${goPackagePath}/v3/version.GitCommit=${rev}")
> +  '';
> +
> +  goPackagePath = "github.com/hairyhenderson/gomplate";

True, but I'm using it on the `buildFlagsArray`. I could change the variable name if that makes the intention clearer.
