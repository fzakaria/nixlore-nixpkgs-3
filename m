From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.XlsxWriter: enable tests and pythonPackages.can: 3.0.0 -> 3.1.0
Date: Sun, 24 Feb 2019 14:19:44 +0000
Message-ID: <56298.rc259622936@nixpkgs.nixlore.dev>
In-Reply-To: <56298.patch.0a41afaecd34@nixpkgs.nixlore.dev>
References: <56298@nixpkgs.nixlore.dev> <56298.patch.0a41afaecd34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56298#discussion_r259622936
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/can/default.nix b/pkgs/development/python-modules/can/default.nix
> @@ -1,29 +1,41 @@
> [...]
> +    sha256 = "01lfsh7drm4qvv909x9i0vnhskdh27mcb5xa86sv9m3zfpq8cjis";
>    };
>  
> -  propagatedBuildInputs = [ wrapt pyserial ];
> -  checkInputs = [ nose mock pytest pytest-timeout ];
> +  disable = isPy33 || isPy34;
>  
> +  propagatedBuildInputs = [ wrapt pyserial ] ++ lib.optionals (pythonOlder "3.5" ) [ typing ];

```suggestion
  propagatedBuildInputs = [ wrapt pyserial ] ++ lib.optional (pythonOlder "3.5") typing;
```
