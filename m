From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: fix darwin build
Date: Tue, 18 Oct 2016 16:30:13 +0000
Message-ID: <19655.rc83895646@nixpkgs.nixlore.dev>
In-Reply-To: <19655.patch.61ce4045985d@nixpkgs.nixlore.dev>
References: <19655@nixpkgs.nixlore.dev> <19655.patch.61ce4045985d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19655#discussion_r83895646
X-GitHub-Login: vbgl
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

Either use `lib.optionals` (note the plural) or do not put `systemd` in a list: `lib.optional` already wraps its second argument into a list.
