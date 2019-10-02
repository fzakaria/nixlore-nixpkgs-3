From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hcloud: init at 1.6.1
Date: Wed, 02 Oct 2019 15:20:51 +0000
Message-ID: <69151.rc330613727@nixpkgs.nixlore.dev>
In-Reply-To: <69151.patch.38594e7d4464@nixpkgs.nixlore.dev>
References: <69151@nixpkgs.nixlore.dev> <69151.patch.38594e7d4464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69151#discussion_r330613727
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hcloud/default.nix b/pkgs/development/python-modules/hcloud/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1skqq36k1dm7mngfg9c93pb1rdvmbapc0cv8zj00hnm63r67hmrj";
> +  };
> +
> +  propagatedBuildInputs = [ future requests python-dateutil ];
> +
> +  checkInputs = [ flake8 isort mock pytest tox ];

tox is used to create python environments, we should be able to remove since nixpkgs handles that for us. (It seems to work with my testing)
```suggestion
  checkInputs = [ flake8 isort mock pytest ];
```
