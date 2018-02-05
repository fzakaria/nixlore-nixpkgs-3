From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Mon, 05 Feb 2018 22:57:33 +0000
Message-ID: <34642.rc166139508@nixpkgs.nixlore.dev>
In-Reply-To: <34642.patch.0725d666d6ee@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev> <34642.patch.0725d666d6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#discussion_r166139508
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patator/default.nix b/pkgs/development/python-modules/patator/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  disabled = !(isPy3k);
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "335e432e6cc591437e316ba8c1da935484ca39fc79e595ccf60ccd9166e965f1";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

Please add the dependencies as arguments instead of `python3Packages`.
