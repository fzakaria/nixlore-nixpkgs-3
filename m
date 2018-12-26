From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ecs-cli: init at 1.12.1
Date: Wed, 26 Dec 2018 00:18:22 +0000
Message-ID: <52605.rc243927309@nixpkgs.nixlore.dev>
In-Reply-To: <52605.rc243734217@nixpkgs.nixlore.dev>
References: <52605@nixpkgs.nixlore.dev> <52605.rc243734217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52605#discussion_r243927309
X-GitHub-Login: Scriptkiddi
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

I have not found a way to disable the unpack phase, could you point me in the right direction?
