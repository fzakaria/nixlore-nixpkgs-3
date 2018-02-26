From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kubernetes: init at 5.0.0
Date: Mon, 26 Feb 2018 15:27:18 +0000
Message-ID: <35668.rc170627799@nixpkgs.nixlore.dev>
In-Reply-To: <35668.rc170624504@nixpkgs.nixlore.dev>
References: <35668@nixpkgs.nixlore.dev> <35668.rc170624504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35668#discussion_r170627799
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/websockets_client/default.nix b/pkgs/development/python-modules/websockets_client/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.47.0";
> +
> +  src = fetchPypi {
> +    inherit version pname;
> +    sha256 = "0jb1446053ryp5p25wsr1hjfdzwfm04a6f3pzpcb63bfz96xqlx4";
> +  };
> +
> +  prePatch = if isPy27 then ''

Well, since I don't think Python 2 support will be dropped in the near future, it is more confusing than helpful.
