From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: decorator: fix Python 2 build
Date: Tue, 18 Feb 2020 17:25:37 +0000
Message-ID: <80435.rc380821704@nixpkgs.nixlore.dev>
In-Reply-To: <80435.patch.36128d716c38@nixpkgs.nixlore.dev>
References: <80435@nixpkgs.nixlore.dev> <80435.patch.36128d716c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80435#discussion_r380821704
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/decorator/default.nix b/pkgs/development/python-modules/decorator/default.nix
> @@ -12,9 +13,12 @@ buildPythonPackage rec {
> [...]
> -    substituteInPlace src/tests/test.py --replace "DocumentationTestCase" "NoDocumentation"
> -  '';
> +  patches = [
> +    (fetchpatch {
> +      url = https://github.com/micheles/decorator/commit/3265f2755d16c0a3dfc9f1feee39722ddc11ee80.patch;
> +      sha256 = "1q5nmff30vccqq5swf2ivm8cn7x3lhz8c9qpj0zddgs2y7fw8syz";
> +    })
> +  ];

to cut down on the number of rebuilds:
```
patches = lib.optional isPy27
    (fetchpatch {
  '';
      url = https://github.com/micheles/decorator/commit/3265f2755d16c0a3dfc9f1feee39722ddc11ee80.patch;
      sha256 = "1q5nmff30vccqq5swf2ivm8cn7x3lhz8c9qpj0zddgs2y7fw8syz";
    });
```
