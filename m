From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix coreclr and upgrade to 2.0.0
Date: Fri, 06 Oct 2017 13:00:13 +0000
Message-ID: <30156.rc143183346@nixpkgs.nixlore.dev>
In-Reply-To: <30156.rc143179412@nixpkgs.nixlore.dev>
References: <30156@nixpkgs.nixlore.dev> <30156.rc143179412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30156#discussion_r143183346
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/coreclr/default.nix b/pkgs/development/compilers/coreclr/default.nix
> @@ -73,7 +61,9 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildPhase = ''
> +    # set -x
>      ./build.sh $BuildArch $BuildType
> +    # set +x

Yep, was troubleshooting. Will be removed in the final version. Thanks, @Mic92
