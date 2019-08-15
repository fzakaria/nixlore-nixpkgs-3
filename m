From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.furl
Date: Thu, 15 Aug 2019 15:20:34 +0000
Message-ID: <66675.rc314360607@nixpkgs.nixlore.dev>
In-Reply-To: <66675.patch.6f8e0c7a649b@nixpkgs.nixlore.dev>
References: <66675@nixpkgs.nixlore.dev> <66675.patch.6f8e0c7a649b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66675#discussion_r314360607
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/furl/default.nix b/pkgs/development/python-modules/furl/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "2.0.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1v2lakx03d5w8954a39ki44xv5mllnq0a0avhxykv9hrzg0yvjpx";
> +  };
> +
> +  nativeBuildInputs = [ pythonPackages.flake8 ];

nativeBuildInputs maps to `setup_requires`, if this is for tests, put it in `checkInputs`
```suggestion
  nativeBuildInputs = [ flake8 ];
```
