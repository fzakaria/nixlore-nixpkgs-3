From: "y0no" <y0no@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Tue, 06 Feb 2018 07:31:44 +0000
Message-ID: <34642.rc166206135@nixpkgs.nixlore.dev>
In-Reply-To: <34642.rc166139010@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev> <34642.rc166139010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#discussion_r166206135
X-GitHub-Login: y0no
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cx_oracle/default.nix b/pkgs/development/python-modules/cx_oracle/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "80545fc7acbdda917dd2b1604c938141256bdfed3ad464a44586c9c2f09c3004";
> +  };
> +  
> +  checkPhase = ''
> +    LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/lib/oracle/12.2/client64/lib

If we don't do that, cx_Oracle don't find Oracle libs :/
