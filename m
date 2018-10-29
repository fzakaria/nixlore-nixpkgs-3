From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zstd: init at 1.3.5.1
Date: Mon, 29 Oct 2018 23:48:25 +0000
Message-ID: <49339.rc229136919@nixpkgs.nixlore.dev>
In-Reply-To: <49339.rc228885862@nixpkgs.nixlore.dev>
References: <49339@nixpkgs.nixlore.dev> <49339.rc228885862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49339#discussion_r229136919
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

I think @dotlambda meant that if you are going to maintain the package and will do update to next stable version, you should not forget to remove `doCheck`. You can edit the comment above to remind yourself (or other contributor).
