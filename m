From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zstd: init at 1.3.5.1
Date: Tue, 30 Oct 2018 13:15:46 +0000
Message-ID: <49339.rc229299569@nixpkgs.nixlore.dev>
In-Reply-To: <49339.rc228885862@nixpkgs.nixlore.dev>
References: <49339@nixpkgs.nixlore.dev> <49339.rc228885862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49339#discussion_r229299569
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zstd/default.nix b/pkgs/development/python-modules/zstd/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0d1ixayncfvikxckj78kr11l1h83zid04b7xfhf18ji8ykqz6fy0";
> +  };
> +
> +  # No such file or directory: 'tests'
> +  doCheck = false;

@dotlambda using `fetchFromGitHub` allows us to run tests. I think, tests are very valuable in this case sine we would like to check that the package works against our zstd. So I would stick with `fetchFromGitHub` at least for this version.
