From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyfcm: init at 1.4.7
Date: Sun, 25 Aug 2019 18:16:11 +0000
Message-ID: <67321.rc317409223@nixpkgs.nixlore.dev>
In-Reply-To: <67321.rc316999108@nixpkgs.nixlore.dev>
References: <67321@nixpkgs.nixlore.dev> <67321.rc316999108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67321#discussion_r317409223
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfcm/default.nix b/pkgs/development/python-modules/pyfcm/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "cce6c999d8ffe39a44c42329f40c73306586102c6379fc726ea217070b72b967";
> +  };
> +
> +  propagatedBuildInputs = [ requests-toolbelt ];
> +
> +  # Pypi does not provide test files
> +  doCheck = false;

However, I just looked at their code, and it looks like it's solely centered around pinging the API. I would change your comment to also say that the unittests also require network access.
