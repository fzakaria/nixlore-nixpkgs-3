From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creddump: init at 0.3
Date: Sun, 08 Mar 2020 22:30:30 +0000
Message-ID: <78483.rc389412264@nixpkgs.nixlore.dev>
In-Reply-To: <78483.patch.d33c39cd8728@nixpkgs.nixlore.dev>
References: <78483@nixpkgs.nixlore.dev> <78483.patch.d33c39cd8728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78483#discussion_r389412264
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/creddump/default.nix b/pkgs/tools/security/creddump/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "debian%2F${version}-1kali2"; # %2F = urlquote("/")
> +    sha256 = "0r3rs2hggsvv619l3fh3c0jli6d3ryyj30ni3hz0nz670z5smzcf";
> +  };
> +
> +  # No setup.py is available
> +  dontBuild = true;
> +  doCheck = false;
> +  propagatedBuildInputs = [ python2 python2Packages.pycrypto ];

BTW on a 2nd thought, I think if you use `propagatedBuildInputs` and `buildPythonApplication`, you don't need `python2` itself there. Try with out it please :).
