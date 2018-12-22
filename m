From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ecs-cli: init at 1.12.1
Date: Sat, 22 Dec 2018 11:30:49 +0000
Message-ID: <52605.rc243734217@nixpkgs.nixlore.dev>
In-Reply-To: <52605.patch.8cb8b2be91c4@nixpkgs.nixlore.dev>
References: <52605@nixpkgs.nixlore.dev> <52605.patch.8cb8b2be91c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52605#discussion_r243734217
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/amazon-ecs-cli/default.nix b/pkgs/tools/virtualization/amazon-ecs-cli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "1.12.1";
> +
> +  src = fetchurl {
> +    url = "https://s3.amazonaws.com/amazon-ecs-cli/ecs-cli-linux-amd64-v${version}";
> +    sha256 = "100iv4cchnxl1s02higga5v3hvawi4c7sqva97x34qigr4r7fxwm";
> +  };
> +
> +  unpackCmd = "mkdir bin; cp $src ./bin/ecs-cli";

Seems to me that `unpackCmd` and `installPhase` can be replaced with
```
install -D $src $out/bin/ecs-cli
```
