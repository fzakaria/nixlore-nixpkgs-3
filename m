From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Fri, 17 May 2019 02:23:38 +0000
Message-ID: <61606.rc284958852@nixpkgs.nixlore.dev>
In-Reply-To: <61606.patch.1b28f782732e@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev> <61606.patch.1b28f782732e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#discussion_r284958852
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  checkInputs = [ hypothesis ];
> +  nativeBuildInputs = [ setuptools_scm ];
> +  propagatedBuildInputs = with pkgs.python3Packages; [
> +      attrs
> +      py
> +      pytest

should go to checkInputs IMHO
