From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.ssreflect: refactor choice of source version
Date: Tue, 06 Nov 2018 12:49:30 +0000
Message-ID: <49780.rc231109171@nixpkgs.nixlore.dev>
In-Reply-To: <49780.rc230826741@nixpkgs.nixlore.dev>
References: <49780@nixpkgs.nixlore.dev> <49780.rc230826741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49780#discussion_r231109171
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
> @@ -4,24 +4,18 @@
> [...]
> +  {
> +    version = "1.6.1";
> +    sha256 = "1j9ylggjzrxz1i2hdl2yhsvmvy5z6l4rprwx7604401080p5sgjw";
> +  }
> +  else throw "No version of math-comp is available for Coq ${coq.coq-version}";
>  
> -  };
> -  param = params."${coq.coq-version}";

Thanks for noticing! Fixed (there is no `params` anymore). As for the `fetchurl` / `fetchFromGitHub` thing, I did not get the difference but in any case this is orthogonal to the current PR and can be changed independently.
