From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 17:05:14 +0000
Message-ID: <39981.rc198915973@nixpkgs.nixlore.dev>
In-Reply-To: <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198915973
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-env.nix b/pkgs/applications/science/math/sage/sage-env.nix
> @@ -0,0 +1,158 @@
> [...]
> +}:
> +
> +let
> +  runtimepath = (lib.makeBinPath ([
> +    "@sage-local@"
> +    "@sage-local@/build"
> +    pythonEnv
> +    python3.buildEnv # empty env to clear PYTHONHOME

I don't follow this. Adding just `python3` is not sufficient?
