From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ecs-cli: add darwin
Date: Fri, 13 Dec 2019 22:47:17 +0000
Message-ID: <75588.rc357861851@nixpkgs.nixlore.dev>
In-Reply-To: <75588.patch.a1c8ec7c3294@nixpkgs.nixlore.dev>
References: <75588@nixpkgs.nixlore.dev> <75588.patch.a1c8ec7c3294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75588#discussion_r357861851
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/amazon-ecs-cli/default.nix b/pkgs/tools/virtualization/amazon-ecs-cli/default.nix
> @@ -4,10 +4,19 @@ stdenv.mkDerivation rec {
> [...]
>    version = "1.18.0";
>  
> -  src = fetchurl {
> -    url = "https://s3.amazonaws.com/amazon-ecs-cli/ecs-cli-linux-amd64-v${version}";
> -    sha256 = "1w4n7rkcxpdzg7450s22a80a27g845n61k2bdfhq4c1md7604nyz";
> -  };
> +  src = fetchurl (
> +    if builtins.currentSystem == "x86_64-linux" then

```suggestion
    if stdenv.hostPlatform.system == "x86_64-linux" then
```
