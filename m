From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: use skopeo on the right platform
Date: Tue, 04 May 2021 12:26:07 +0000
Message-ID: <63865.rc625736630@nixpkgs.nixlore.dev>
In-Reply-To: <63865.rc613386178@nixpkgs.nixlore.dev>
References: <63865@nixpkgs.nixlore.dev> <63865.rc613386178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63865#discussion_r625736630
X-GitHub-Login: ajs124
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

How does this reduce output size, if I just want to extract some files from a container image? I'll need to create a tar, just to unpack it again in the next build step.
