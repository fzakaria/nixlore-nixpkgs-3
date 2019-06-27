From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Thu, 27 Jun 2019 21:53:53 +0000
Message-ID: <63692.rc298385051@nixpkgs.nixlore.dev>
In-Reply-To: <63692.patch.ebc7951c27c7@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev> <63692.patch.ebc7951c27c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#discussion_r298385051
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-django/default.nix b/pkgs/development/python-modules/pylint-django/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1xbnmsh3d820am2blrpc5cl371il66182z80dni9gp7vpxi2amn0";
> +  };
> +
> +  propagatedBuildInputs = [ pylint-plugin-utils pylint ];
> +  checkInputs = [ django_tables2 factory_boy pytest ];
> +
> +  checkPhase = "python pylint_django/tests/test_func.py";

Use `${python.interpreter}` instead of `python`.
