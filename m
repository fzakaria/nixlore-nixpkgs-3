From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc8: init at 8.1.0
Date: Thu, 03 May 2018 08:42:00 +0000
Message-ID: <39866.rc185729535@nixpkgs.nixlore.dev>
In-Reply-To: <39866.rc185725566@nixpkgs.nixlore.dev>
References: <39866@nixpkgs.nixlore.dev> <39866.rc185725566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39866#discussion_r185729535
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -0,0 +1,519 @@
> [...]
> +, gnused ? null
> +, cloog # unused; just for compat with gcc4, as we override the parameter on some places
> +, darwin ? null
> +, buildPlatform, hostPlatform, targetPlatform
> +, buildPackages
> +}:
> +
> +assert langJava     -> zip != null && unzip != null

Oh, yeah, right you are. Should the arguments stay in place and go unused (apart from maybe an `assert not langJava`), or should I remove them altogether (https://github.com/NixOS/nixpkgs/blob/ba52ae50488de85a9cf60a3a04f1c9ca7122ec74/pkgs/development/compilers/gcc/7/default.nix#L30 seems to suggest that the first option would be more conventional.)
