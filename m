From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: init at 0.8.0
Date: Tue, 26 May 2020 00:13:33 +0000
Message-ID: <76997.rc430102535@nixpkgs.nixlore.dev>
In-Reply-To: <76997.patch.710a48751a4d@nixpkgs.nixlore.dev>
References: <76997@nixpkgs.nixlore.dev> <76997.patch.710a48751a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76997#discussion_r430102535
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [ numpy pytorch scikitlearn scipy tabulate tqdm ];
> +  checkInputs = [ pytest pytestcov flaky pandas ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    pytest -k 'not test_load_cuda_params_to_cpu and not test_pickle_load'
> +    runHook postCheck
> +  '';

Replace section with: 

```nix
  disabledTests = [
    # on CPU, these expect artifacts from previous GPU run
    "test_load_cuda_params_to_cpu"
    "test_pickle_load"
  ];
```
