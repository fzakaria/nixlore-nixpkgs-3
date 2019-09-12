From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.pysmt: init at 0.8.0
Date: Thu, 12 Sep 2019 04:31:43 +0000
Message-ID: <68422.rc323551923@nixpkgs.nixlore.dev>
In-Reply-To: <68422.patch.abf6ed4825a6@nixpkgs.nixlore.dev>
References: <68422@nixpkgs.nixlore.dev> <68422.patch.abf6ed4825a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68422#discussion_r323551923
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmt/default.nix b/pkgs/development/python-modules/pysmt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  checkInputs = [ nose ];
> +
> +  meta = with lib; {
> +    description = "A solver-agnostic library for SMT Formulae manipulation and solving";
> +    homepage = "https://github.com/pysmt/pysmt";
> +    license = licenses.bsd2;

PySMT uses Apache License 2.0, this should be changed to `licenses.asl20`
