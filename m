From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: init at 3.6.0
Date: Mon, 13 Apr 2020 16:31:53 +0000
Message-ID: <85157.rc407572944@nixpkgs.nixlore.dev>
In-Reply-To: <85157.patch.7036817a8f57@nixpkgs.nixlore.dev>
References: <85157@nixpkgs.nixlore.dev> <85157.patch.7036817a8f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85157#discussion_r407572944
X-GitHub-Login: doronbehar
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

```suggestion
```

This is relevant only for `buildGoPackage`.
