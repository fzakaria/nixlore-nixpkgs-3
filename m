From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bumpversion: init at 0.5.3
Date: Fri, 08 Feb 2019 17:11:37 +0000
Message-ID: <55034.rc255159870@nixpkgs.nixlore.dev>
In-Reply-To: <55034.patch.7676f6cccb9f@nixpkgs.nixlore.dev>
References: <55034@nixpkgs.nixlore.dev> <55034.patch.7676f6cccb9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55034#discussion_r255159870
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bumpversion/default.nix b/pkgs/development/python-modules/bumpversion/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  # stuck at `AttributeError: module 'enum' has no attribute 'IntFlag'`
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Version-bump your software with a single command";
> +    homepage = https://github.com/peritus/bumpversion;
> +    maintainers = with maintainers; [ peterromfeldhk ];
> +    license = with licenses; [ mit ];

```suggestion
    license = licenses.mit;
```
