From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 01:55:00 +0000
Message-ID: <61253.rc401312529@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401312529
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
> @@ -41,22 +41,14 @@ buildPythonPackage rec {
> [...]
>  
>    doCheck = !stdenv.isAarch64;
>    # Skip test_feature_importance_regression - does web fetch
> +  # skip test_ard_accuracy_on_easy_problem due to https://github.com/scikit-learn/scikit-learn/issues/16097
>    checkPhase = ''
>      cd $TMPDIR
> -    HOME=$TMPDIR OMP_NUM_THREADS=1 pytest -k "not test_feature_importance_regression" --pyargs sklearn
> +    HOME=$TMPDIR OMP_NUM_THREADS=1 pytest -k "not test_feature_importance_regression and not test_ard_accuracy_on_easy_problem" --pyargs sklearn

(optional) Could be using `pytestCheckHook`
