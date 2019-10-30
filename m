From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Wed, 30 Oct 2019 08:28:03 +0000
Message-ID: <68097.rc340479562@nixpkgs.nixlore.dev>
In-Reply-To: <68097.rc328412897@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev> <68097.rc328412897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#discussion_r340479562
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      --replace "simplification==0.4.2" ""
> +    substituteInPlace setup.cfg \
> +      --replace "simplification" "" 
> +  '';
> +
> +  checkPhase =''pytest'';
> +  checkInputs = [ pytest ];
> +  doCheck = false;

I have reverted this back to PyPi.
