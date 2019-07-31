From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwgen-secure: init at 0.9.1
Date: Wed, 31 Jul 2019 02:04:49 +0000
Message-ID: <65618.rc309013126@nixpkgs.nixlore.dev>
In-Reply-To: <65618.r268752696@nixpkgs.nixlore.dev>
References: <65618@nixpkgs.nixlore.dev> <65618.r268752696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65618#discussion_r309013126
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pwgen_secure/default.nix b/pkgs/tools/security/pwgen_secure/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, python3Packages, fetchFromGitHub }:
> +
> +with python3Packages;
> +
> +buildPythonApplication rec {
> +  pname = "pwgen_secure";
> +  version = "0.9.1";
> +

We need to use the `disabled` argument to disable anything older than the documented python versions
* https://github.com/mjmunger/pwgen_secure/blob/master/setup.py#L19
* https://github.com/mjmunger/pwgen_secure#installation
