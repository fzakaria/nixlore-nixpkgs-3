From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastbencode: enable tests
Date: Fri, 25 Dec 2026 08:54:55 +0000
Message-ID: <606102.rc5053921827@nixpkgs.nixlore.dev>
In-Reply-To: <606102.rc5050292307@nixpkgs.nixlore.dev>
References: <606102@nixpkgs.nixlore.dev> <606102.rc5050292307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606102#discussion_r5053921827
X-GitHub-Login: ShamrockLee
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

I rebased PR #525430 which teaches `unittestCheckHook` structural flags like `pytestCheckHook`.
It also updated the document adding the caveats of using `pytestCheckHook` instead of `unittestCheckHook`.
Please take a look!
- #525430
