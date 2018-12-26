From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ecs-cli: init at 1.12.1
Date: Wed, 26 Dec 2018 13:40:04 +0000
Message-ID: <52605.rc243997208@nixpkgs.nixlore.dev>
In-Reply-To: <52605.rc243734217@nixpkgs.nixlore.dev>
References: <52605@nixpkgs.nixlore.dev> <52605.rc243734217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52605#discussion_r243997208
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

A simple way to disable specific phases is to set them to ":", as in
```nix
{
   unpackPhase = ":";
}
```
