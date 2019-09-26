From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Thu, 26 Sep 2019 02:34:00 +0000
Message-ID: <68097.rc328413168@nixpkgs.nixlore.dev>
In-Reply-To: <68097.rc328412897@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev> <68097.rc328412897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#discussion_r328413168
X-GitHub-Login: CMCDragonkai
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

Since the tests aren't working from the Github source anyway, maybe we can revert back to PyPi? @jonringer.
