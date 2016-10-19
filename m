From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: fix darwin build
Date: Wed, 19 Oct 2016 07:30:10 +0000
Message-ID: <19655.rc84010838@nixpkgs.nixlore.dev>
In-Reply-To: <19655.rc83895646@nixpkgs.nixlore.dev>
References: <19655@nixpkgs.nixlore.dev> <19655.rc83895646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19655#discussion_r84010838
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -19,7 +19,8 @@ let
>  
>        enableParallelBuilding = true;
>  
> -      buildInputs = [ flex bison pkgconfig systemd ];
> +      buildInputs = [ flex bison pkgconfig ]
> +      ++ lib.optional stdenv.isLinux [systemd ];

@peterhoeg no problem.
@vbgl thx for the lib.optional tip, i'll amend my commit in short
