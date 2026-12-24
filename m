From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastbencode: enable tests
Date: Thu, 24 Dec 2026 22:32:59 +0000
Message-ID: <606102.rc5050683746@nixpkgs.nixlore.dev>
In-Reply-To: <606102.rc5050292307@nixpkgs.nixlore.dev>
References: <606102@nixpkgs.nixlore.dev> <606102.rc5050292307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606102#discussion_r5050683746
X-GitHub-Login: Sigmanificient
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

This is using unittest, which should be treated differently to pytest! We had a discussion about this with @ShamrockLee some time ago. See also this: https://github.com/NixOS/nixpkgs/issues/550532#issuecomment-5318288467
