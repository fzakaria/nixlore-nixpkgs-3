From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: use skopeo on the right platform
Date: Wed, 14 Apr 2021 16:11:12 +0000
Message-ID: <63865.rc613386178@nixpkgs.nixlore.dev>
In-Reply-To: <63865.patch.ceab72e21b98@nixpkgs.nixlore.dev>
References: <63865@nixpkgs.nixlore.dev> <63865.patch.ceab72e21b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63865#discussion_r613386178
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -250,6 +253,12 @@ rec {
> [...]
>        ${postUmount}
>        '');
> +    in
> +    runCommand name {} ''
> +      mkdir -p $out
> +      cd ${result}
> +      cp layer.tar json VERSION $out
> +    '';

Could you clarify the purpose of this `runCommand` wrapper?
It was found to be broken: https://github.com/NixOS/nixpkgs/pull/80068/files#r613275987
