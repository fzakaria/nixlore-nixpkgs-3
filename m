From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.ssreflect: refactor choice of source version
Date: Mon, 05 Nov 2018 16:51:43 +0000
Message-ID: <49780.rc230827127@nixpkgs.nixlore.dev>
In-Reply-To: <49780.rc230826741@nixpkgs.nixlore.dev>
References: <49780@nixpkgs.nixlore.dev> <49780.rc230826741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49780#discussion_r230827127
X-GitHub-Login: Mic92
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

Although it should use `fetchFromGitHub` instead of `fetchurl` since the archive's checksum can change if github decides to regenerate the archive.
