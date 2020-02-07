From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpcurl: add darwin as a supported platform
Date: Fri, 07 Feb 2020 15:57:29 +0000
Message-ID: <79442.rc376467900@nixpkgs.nixlore.dev>
In-Reply-To: <79442.rc376436668@nixpkgs.nixlore.dev>
References: <79442@nixpkgs.nixlore.dev> <79442.rc376436668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79442#discussion_r376467900
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/grpcurl/default.nix b/pkgs/tools/networking/grpcurl/default.nix
> @@ -22,6 +22,7 @@ buildGoPackage rec {
>      description = "Like cURL, but for gRPC: Command-line tool for interacting with gRPC servers";
>      homepage = https://github.com/fullstorydev/grpcurl;
>      license = stdenv.lib.licenses.mit;
> +    platforms = with stdenv.lib.platforms; linux ++ darwin;

I should have checked better. Thanks! Will close the PR.
