From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docplex: init at 2.12.182
Date: Tue, 18 Feb 2020 22:03:05 +0000
Message-ID: <78875.rc380962447@nixpkgs.nixlore.dev>
In-Reply-To: <78875.patch.cc4cc72d726d@nixpkgs.nixlore.dev>
References: <78875@nixpkgs.nixlore.dev> <78875.patch.cc4cc72d726d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78875#discussion_r380962447
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docplex/default.nix b/pkgs/development/python-modules/docplex/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    docloud
> +    requests
> +  ]
> +    ++ lib.optional isPy27 futures
> +  ;

feels odd to have these on 3 extra lines
```
    ++ lib.optional isPy27 futures;
```
or
```
  ]  ++ lib.optional isPy27 futures;
```
