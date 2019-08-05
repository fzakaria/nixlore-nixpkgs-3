From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] v2ray: init at 4.21.3
Date: Mon, 05 Aug 2019 18:09:24 +0000
Message-ID: <66089.rc310727202@nixpkgs.nixlore.dev>
In-Reply-To: <66089.patch.3e1fc7ac1e1d@nixpkgs.nixlore.dev>
References: <66089@nixpkgs.nixlore.dev> <66089.patch.3e1fc7ac1e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66089#discussion_r310727202
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2ray/default.nix b/pkgs/tools/networking/v2ray/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  nativeBuildInputs = [ go ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    go build -o v2ray v2ray.com/core/main
> +    go build -o v2ctl v2ray.com/core/infra/control/main

for completeness
```suggestion
    go build -o v2ctl v2ray.com/core/infra/control/main
    runHook postBuild
```
