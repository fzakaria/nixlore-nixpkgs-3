From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub-ldapauthenticator: init at 1.1
Date: Sat, 24 Feb 2018 16:09:09 +0000
Message-ID: <35467.rc170424986@nixpkgs.nixlore.dev>
In-Reply-To: <35467.patch.23b6f5e22962@nixpkgs.nixlore.dev>
References: <35467@nixpkgs.nixlore.dev> <35467.patch.23b6f5e22962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35467#discussion_r170424986
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix b/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  # No tests in archive
> +  doCheck = false;
> +   
> +  propagatedBuildInputs = [ jupyterhub ldap3 ];
> +
> +  disabled = pythonOlder "3.4";

Why that? The README says

> I've only tested with python3 - anyone willing to test with python2 is welcome to do so! There's no reason it shouldn't work.
