From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certbot: 0.31.0 -> ... -> 0.35.0
Date: Thu, 05 Sep 2019 15:57:37 +0000
Message-ID: <61203.rc321349163@nixpkgs.nixlore.dev>
In-Reply-To: <61203.patch.f43b5d42e674@nixpkgs.nixlore.dev>
References: <61203@nixpkgs.nixlore.dev> <61203.patch.f43b5d42e674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61203#discussion_r321349163
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -40,7 +40,8 @@ python3Packages.buildPythonApplication rec {
>      done
>    '';
>  
> -  doCheck = !stdenv.isDarwin; # On Hydra Darwin tests fail with "Too many open files".
> +  checkInputs = with python3Packages; [ pytest pyyaml ];

@dtzWill if `doCheck` is `false` why are you adding `checkInputs`?
