From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.djangorestframework-simplejwt: init at 4.4.0
Date: Wed, 22 Jan 2020 08:10:01 +0000
Message-ID: <78250.rc369415904@nixpkgs.nixlore.dev>
In-Reply-To: <78250.patch.7699bd6403a8@nixpkgs.nixlore.dev>
References: <78250@nixpkgs.nixlore.dev> <78250.patch.7699bd6403a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78250#discussion_r369415904
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework-simplejwt/default.nix b/pkgs/development/python-modules/djangorestframework-simplejwt/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "c315be70aa12a5f5790c0ab9acd426c3a58eebea65a77d0893248c5144a5080c";
> +  };
> +  
> +  propagatedBuildInputs = [ django djangorestframework pyjwt ];
> +  
> +  doCheck = false; # Test raises django.core.exceptions.ImproperlyConfigured

```suggestion
  # Test raises django.core.exceptions.ImproperlyConfigured
  doCheck = false;
```
