From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_compose: add darwin to platforms
Date: Tue, 19 Dec 2017 12:52:19 +0000
Message-ID: <32842.rc157744635@nixpkgs.nixlore.dev>
In-Reply-To: <32842.patch.2bb24283ccd3@nixpkgs.nixlore.dev>
References: <32842@nixpkgs.nixlore.dev> <32842.patch.2bb24283ccd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32842#discussion_r157744635
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docker_compose/default.nix b/pkgs/development/python-modules/docker_compose/default.nix
> @@ -41,7 +41,7 @@ buildPythonApplication rec {
>      homepage = https://docs.docker.com/compose/;
>      description = "Multi-container orchestration for Docker";
>      license = licenses.asl20;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

the whole line should be removed instead as it is already set to this value by `buildPythonPackage`
