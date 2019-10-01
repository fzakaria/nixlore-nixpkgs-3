From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.qds_sdk: init at 1.12.0
Date: Tue, 01 Oct 2019 15:26:44 +0000
Message-ID: <70055.rc330122865@nixpkgs.nixlore.dev>
In-Reply-To: <70055.patch.f2a1d489898e@nixpkgs.nixlore.dev>
References: <70055@nixpkgs.nixlore.dev> <70055.patch.f2a1d489898e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70055#discussion_r330122865
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qds_sdk/default.nix b/pkgs/development/python-modules/qds_sdk/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    urllib3 
> +  ];
> +
> +  checkInputs = [ pytest mock ];
> +  checkPhase = ''
> +    py.test --disable-pytest-warnings tests
> +  '';
> +  doCheck = true;

minor point, and doesn't really matter, but `buildPythonPackage` will default doCheck to true. This line shouldn't be needed.
```suggestion
```
