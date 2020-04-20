From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lektor: fix "ImportError: No module named pkg_resources"
Date: Mon, 20 Apr 2020 21:41:06 +0000
Message-ID: <85472.rc411711372@nixpkgs.nixlore.dev>
In-Reply-To: <85472.patch.4a516c0a9de0@nixpkgs.nixlore.dev>
References: <85472@nixpkgs.nixlore.dev> <85472.patch.4a516c0a9de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85472#discussion_r411711372
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
> @@ -37,6 +38,8 @@ buildPythonPackage rec {
>      flask pyopenssl ndg-httpsclient
>    ] ++ lib.optionals isPy27 [ functools32 ];
>  
> +  pythonPath = [ setuptools ];

setuptools is available during build/installation. This needs to be exposed at runtime
```suggestion
```
