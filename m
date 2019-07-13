From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.starfish: init at 0.1.3
Date: Sat, 13 Jul 2019 10:34:47 +0000
Message-ID: <64692.rc303200567@nixpkgs.nixlore.dev>
In-Reply-To: <64692.patch.ffc44dccdbca@nixpkgs.nixlore.dev>
References: <64692@nixpkgs.nixlore.dev> <64692.patch.ffc44dccdbca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64692#discussion_r303200567
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asciitree/default.nix b/pkgs/development/python-modules/asciitree/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "4aa4b9b649f85e3fcb343363d97564aa1fb62e249677f2e18a96765145cc0f6e";
> +  };
> +
> +  # tests not included with pypi release
> +  doCheck = false;

Tests are really important to make sure you're not getting broken by upstream packages or breaking downstream packages. Do you mind pulling from the 0.3.3 release on https://github.com/mbr/asciitree
