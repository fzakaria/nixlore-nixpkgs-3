From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pythonPackages.nipype: 0.10.0 -> 0.14.0
Date: Wed, 17 Jan 2018 00:00:19 +0000
Message-ID: <33916.rc161923341@nixpkgs.nixlore.dev>
In-Reply-To: <33916.rc161813905@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev> <33916.rc161813905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916#discussion_r161923341
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0airdrh93vwmbfkqxp5cqfzm0zzqcvjnvphv3zhg197y39xxpl1k";
> +  };
> +
> +  doCheck = false; # fails with TypeError: None is not callable
> +  checkInputs = [ which ];
> +  buildInputs = [ pytest mock ];

I should move `which` back to buildInputs?

Sorry, I am not aware of a few of these conventions. Are they documented somewhere?
