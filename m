From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.batchgenerators: init at 0.19.7
Date: Thu, 05 Mar 2020 23:39:35 +0000
Message-ID: <81739.rc388628437@nixpkgs.nixlore.dev>
In-Reply-To: <81739.patch.1b4bb4405000@nixpkgs.nixlore.dev>
References: <81739@nixpkgs.nixlore.dev> <81739.patch.1b4bb4405000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81739#discussion_r388628437
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/threadpoolctl/default.nix b/pkgs/development/python-modules/threadpoolctl/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ flit ];
> +  checkInputs = [ pytest pytestcov numpy scipy ];
> +
> +  checkPhase = "pytest tests -k 'not test_nested_prange_blas'";
> +  # cython doesn't get run on the tests when added to nativeBuildInputs, breaking this test
> +
> +  meta = with lib; {
> +    homepage = https://github.com/joblib/threadpoolctl;

```suggestion
    homepage = "https://github.com/joblib/threadpoolctl";
```
