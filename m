From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: use skopeo on the right platform
Date: Wed, 29 Sep 2021 13:46:26 +0000
Message-ID: <63865.rc718531168@nixpkgs.nixlore.dev>
In-Reply-To: <63865.rc613386178@nixpkgs.nixlore.dev>
References: <63865@nixpkgs.nixlore.dev> <63865.rc613386178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63865#discussion_r718531168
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

I realize now that I asked the wrong person about these lines. Should've been @dingxiangfei2009 
Oh well.
