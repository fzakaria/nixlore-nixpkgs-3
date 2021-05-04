From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: use skopeo on the right platform
Date: Tue, 04 May 2021 12:33:42 +0000
Message-ID: <63865.rc625741385@nixpkgs.nixlore.dev>
In-Reply-To: <63865.rc613386178@nixpkgs.nixlore.dev>
References: <63865@nixpkgs.nixlore.dev> <63865.rc613386178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63865#discussion_r625741385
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

It seems to have very little utililty. The only role I can think of for this `runCommand` call is to keep redundant files from propagating to other derivations, but that should probably be done in `result` itself instead.

@srhb is there anything to this code that we're not thinking of?
