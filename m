From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scan-build: init at 2.0.18
Date: Tue, 18 Feb 2020 00:09:51 +0000
Message-ID: <80374.rc380403171@nixpkgs.nixlore.dev>
In-Reply-To: <80374.patch.af8ed4ce2d6c@nixpkgs.nixlore.dev>
References: <80374@nixpkgs.nixlore.dev> <80374.patch.af8ed4ce2d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80374#discussion_r380403171
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scan-build/default.nix b/pkgs/development/python-modules/scan-build/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  disabled = isPy27;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "296bb899dc4c126b985fca0c15c9ec20cf758b7c7ff830db64c4ca971d886797";
> +  };
> +
> +  doCheck = false;

please checkout from github and run unit tests https://github.com/rizsotto/scan-build/tree/master/tests/unit
