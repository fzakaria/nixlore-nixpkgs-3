From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kubernetes: init at 5.0.0
Date: Mon, 26 Feb 2018 15:25:33 +0000
Message-ID: <35668.rc170627206@nixpkgs.nixlore.dev>
In-Reply-To: <35668.rc170624504@nixpkgs.nixlore.dev>
References: <35668@nixpkgs.nixlore.dev> <35668.rc170624504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35668#discussion_r170627206
X-GitHub-Login: lsix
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

yes, it is not necessary. It is more a way to tell maintainers it was only expected for python-2.7, but I can happily drop it if you prefer.
