From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tatsu: init at 4.4.0, ics: init at 0.6
Date: Sun, 27 Oct 2019 18:00:56 +0000
Message-ID: <72111.rc339355676@nixpkgs.nixlore.dev>
In-Reply-To: <72111.patch.e15efb84455a@nixpkgs.nixlore.dev>
References: <72111@nixpkgs.nixlore.dev> <72111.patch.e15efb84455a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72111#discussion_r339355676
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tatsu/default.nix b/pkgs/development/python-modules/tatsu/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ colorama mypy pyyaml regex ]
> +    ++ stdenv.lib.optionals (pythonOlder "3.7") [ dataclasses ]
> +    ++ stdenv.lib.optionals (pythonOlder "3.5") [ typing ]
> +    ++ stdenv.lib.optional (!doCheck) pytestrunner; # TODO
> +  checkInputs = [ pytestrunner pytest-mypy ];

pytestrunner is a setup_reqiures package, should go to nativeBuildInputs
```suggestion
  checkInputs = [ pytestrunner pytest-mypy ];
```
