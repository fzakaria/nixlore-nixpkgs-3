From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.7 -> 0.11.8
Date: Thu, 16 Aug 2018 18:00:04 +0000
Message-ID: <45117.rc210688251@nixpkgs.nixlore.dev>
In-Reply-To: <45117.rc210658719@nixpkgs.nixlore.dev>
References: <45117@nixpkgs.nixlore.dev> <45117.rc210658719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45117#discussion_r210688251
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -104,8 +104,8 @@ in rec {
> [...]
>    terraform_0_11 = pluggable (generic {
> -    version = "0.11.7";
> -    sha256 = "0q5gl8yn1f8fas1v68lz081k88gbmlk7f2xqlwqmh01qpqjxd42q";
> +    version = "0.11.8";
> +    sha256 = "1kdmx21l32vj5kvkimkx0s5mxgmgkdwlgbin4f3iqjflzip0cddh";
>      patches = [ ./provider-path.patch ];
>      passthru = { inherit plugins; };
>    });

Terraform seems to only release incrementally. Once 0.11 was out they only published TINY releases for 0.11. In general they are pretty good with backward-compatibility in TINY releases so one per MAJOR.MINOR should be ok.

After that we should limit the number of concurrent versions where N~=2 to make migrations easier. Some times it's not possible because for example `terragrunt` was depending on an old release.
