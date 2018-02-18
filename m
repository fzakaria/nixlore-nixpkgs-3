From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests-unixsocket: init at 0.1.5
Date: Sun, 18 Feb 2018 11:27:42 +0000
Message-ID: <35056.rc168948559@nixpkgs.nixlore.dev>
In-Reply-To: <35056.patch.04c371375537@nixpkgs.nixlore.dev>
References: <35056@nixpkgs.nixlore.dev> <35056.patch.04c371375537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35056#discussion_r168948559
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-unixsocket/default.nix b/pkgs/development/python-modules/requests-unixsocket/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # has unpackaged test dependency pytest-capturelog, should be
> +  # ported to use the now-upstream pytest log capture functionality
> +  doCheck = false;
> +
> +  meta = {

`meta = with lib; {`
