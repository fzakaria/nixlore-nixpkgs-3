From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.m3u8: init at 0.5.2
Date: Wed, 18 Dec 2019 22:17:24 +0000
Message-ID: <74110.rc359597120@nixpkgs.nixlore.dev>
In-Reply-To: <74110.patch.da2a9541d451@nixpkgs.nixlore.dev>
References: <74110@nixpkgs.nixlore.dev> <74110.patch.da2a9541d451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74110#discussion_r359597120
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/m3u8/default.nix b/pkgs/development/python-modules/m3u8/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  checkInputs = [ bottle pytest pytestcov ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} -m pytest tests/test_parser.py
> +    ${python.interpreter} -m pytest tests/test_model.py
> +    ${python.interpreter} -m pytest tests/test_variant_m3u8.py

this can be simply:
```
  pytest tests/test_{parser,model,variant_m3u8}.py
```
