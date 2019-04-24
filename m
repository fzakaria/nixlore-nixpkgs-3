From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyomo: init at 5.6.5
Date: Wed, 24 Apr 2019 13:16:24 +0000
Message-ID: <59545.rc278118608@nixpkgs.nixlore.dev>
In-Reply-To: <59545.rc278110116@nixpkgs.nixlore.dev>
References: <59545@nixpkgs.nixlore.dev> <59545.rc278110116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59545#discussion_r278118608
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyomo/default.nix b/pkgs/development/python-modules/pyomo/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkPhase = ''
> +    rm pyomo/bilevel/tests/test_blp.py \
> +       pyomo/version/tests/test_installer.py
> +    nosetests
> +  '';
> +
> +  meta = with lib; {
> +    description = "Pyomo: Python Optimization Modeling Objects";

Not needed, but please adhere to the contributing guidelines next time!
