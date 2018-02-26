From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kubernetes: init at 5.0.0
Date: Mon, 26 Feb 2018 13:31:31 +0000
Message-ID: <35668.rc170590887@nixpkgs.nixlore.dev>
In-Reply-To: <35668.patch.eaa94b29ee9d@nixpkgs.nixlore.dev>
References: <35668@nixpkgs.nixlore.dev> <35668.patch.eaa94b29ee9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35668#discussion_r170590887
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/websockets_client/default.nix b/pkgs/development/python-modules/websockets_client/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.46.0";
> +
> +  src = fetchPypi {
> +    inherit version pname;
> +    sha256 = "0f1p9zkzpw0q1cqwnfn788mj3fjqg5z3vsd9pjnz50dk12znngwk";
> +  };
> +
> +  testInputs = [ unittest2 ];

`checkInputs`? However, it seems like this is not needed.
