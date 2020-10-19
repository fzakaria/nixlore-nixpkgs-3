From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Mon, 19 Oct 2020 15:04:20 +0000
Message-ID: <85810.rc507827340@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r507827340
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  checkInputs = [ pytest coverage ];
> +  checkPhase = ''
> +    export PATH=${yices}/bin:${z3}/bin:$PATH
> +    # pytest tests/ethereum # TODO: enable when solc works
> +    pytest tests/native -k 'not test_chmod'
> +    pytest tests/other
> +    pytest tests/wasm
> +  '';

```suggestion
  checkInputs = [ pytestCheckHook ];
  preCheck = "export PATH=${yices}/bin:${z3}/bin:$PATH";
  pytestFlagsArray = [
    "--ignore=tests/ethereum"
  ];
  disabledTests = [ "test_chmod" ];
```
We usually don't bother running coverage in nixpkgs.
