From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastbencode: enable tests
Date: Thu, 24 Dec 2026 21:24:22 +0000
Message-ID: <606102.rc5050292307@nixpkgs.nixlore.dev>
In-Reply-To: <606102.patch.d82f23ba4495@nixpkgs.nixlore.dev>
References: <606102@nixpkgs.nixlore.dev> <606102.patch.d82f23ba4495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606102#discussion_r5050292307
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastbencode/default.nix b/pkgs/development/python-modules/fastbencode/default.nix
> @@ -40,17 +40,18 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "fastbencode" ];
>  
> -  checkPhase = ''
> -    runHook preCheck
> -    ${python.interpreter} -m unittest tests.test_suite
> -    runHook postCheck
> +  nativeCheckInputs = [ unittestCheckHook ];

Try pytestCheckHook.
