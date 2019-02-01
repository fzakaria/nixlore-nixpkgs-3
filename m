From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.azure-keyvault: init at 1.1.0
Date: Fri, 01 Feb 2019 13:26:34 +0000
Message-ID: <54976.rc253048177@nixpkgs.nixlore.dev>
In-Reply-To: <54976.patch.376b7fd8141a@nixpkgs.nixlore.dev>
References: <54976@nixpkgs.nixlore.dev> <54976.patch.376b7fd8141a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54976#discussion_r253048177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-keyvault/default.nix b/pkgs/development/python-modules/azure-keyvault/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  # no tests in pypi package, not sure how to do fetchFromGitHub with this monorepo
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Microsoft Azure Key Vault Client Library";
> +    homepage = https://github.com/Azure/azure-sdk-for-python/tree/master/azure-keyvault;
> +    maintainers= with maintainers; [ peterromfeldhk ];
> +    license = with licenses; [ mit ];

```suggestion
    license = licenses.mit;
```
