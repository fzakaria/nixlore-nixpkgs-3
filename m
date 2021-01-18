From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.testing-postgresql: init at unstable-2017-10-31
Date: Mon, 18 Jan 2021 18:31:01 +0000
Message-ID: <74716.rc559740719@nixpkgs.nixlore.dev>
In-Reply-To: <74716.patch.e4fb0f324c5f@nixpkgs.nixlore.dev>
References: <74716@nixpkgs.nixlore.dev> <74716.patch.e4fb0f324c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74716#discussion_r559740719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testing-postgresql/default.nix b/pkgs/development/python-modules/testing-postgresql/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  # Fix tests for Darwin build. See:
> +  # https://github.com/NixOS/nixpkgs/pull/74716#issuecomment-598546916
> +  __darwinAllowLocalNetworking = true;
> +
> +  checkInputs = [ pytest psycopg2 sqlalchemy ];
> +  checkPhase = ''
> +    pytest tests
> +  '';

```suggestion
  checkInputs = [ pytestCheckHook psycopg2 sqlalchemy ];
```
