From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.filterpy: init at 1.4.5
Date: Thu, 11 Oct 2018 19:36:27 +0000
Message-ID: <48192.rc224578201@nixpkgs.nixlore.dev>
In-Reply-To: <48192.rc224571641@nixpkgs.nixlore.dev>
References: <48192@nixpkgs.nixlore.dev> <48192.rc224571641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48192#discussion_r224578201
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filterpy/default.nix b/pkgs/development/python-modules/filterpy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    extension = "zip";
> +    sha256 = "4f2a4d39e4ea601b9ab42b2db08b5918a9538c168cff1c6895ae26646f3d73b1";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ numpy scipy matplotlib ];
> +
> +  # single test fails

I tested the master branch without nix and that test fails then too. Also the repository has tests but does not run then with CI. I have added a better comment to explain why the test fails.
