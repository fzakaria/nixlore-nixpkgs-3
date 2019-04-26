From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnooper: init at 0.3.0
Date: Fri, 26 Apr 2019 19:16:16 +0000
Message-ID: <60228.rc279072986@nixpkgs.nixlore.dev>
In-Reply-To: <60228.patch.afe5f9ad6a1c@nixpkgs.nixlore.dev>
References: <60228@nixpkgs.nixlore.dev> <60228.patch.afe5f9ad6a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60228#discussion_r279072986
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-toolbox/default.nix b/pkgs/development/python-modules/python-toolbox/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  # https://github.com/cool-RR/python_toolbox/issues/3
> +  # These tests are failing
> +  preCheck = ''
> +    rm source_py{2,3}/test_python_toolbox/test_combi/test_extensive.py
> +    rm source_py{2,3}/test_python_toolbox/test_cute_testing/test_raise_assertor.py
> +  '';
> +
> +  checkInput = [

```suggestion
  checkInputs = [
```
