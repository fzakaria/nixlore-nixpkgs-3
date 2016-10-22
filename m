From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hyperterm: 0.7.6 -> (Hyper) 0.8.3
Date: Sat, 22 Oct 2016 19:29:19 +0000
Message-ID: <19782.rc84583706@nixpkgs.nixlore.dev>
In-Reply-To: <19782.patch.71b92ecfea0c@nixpkgs.nixlore.dev>
References: <19782@nixpkgs.nixlore.dev> <19782.patch.71b92ecfea0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19782#discussion_r84583706
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyper/default.nix b/pkgs/applications/misc/hyper/default.nix
> @@ -11,11 +11,11 @@ let
>    ];
>  in
>  stdenv.mkDerivation rec {
> -  version = "0.7.6";
> -  name = "hyperterm-${version}";
> +  version = "0.8.3";
> +  name = "hyper-${version}";
>    src = fetchurl {

Better to use `fetchFromGitHub { owner = "zeit"; repo = "hyper"; rev = "v${version}"; sha256 = "..." }`.
