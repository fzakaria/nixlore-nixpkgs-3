From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Fri, 19 Jun 2020 09:27:07 +0000
Message-ID: <85023.rc442731963@nixpkgs.nixlore.dev>
In-Reply-To: <85023.patch.a71acfeb0bab@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev> <85023.patch.a71acfeb0bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#discussion_r442731963
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debts/default.nix b/pkgs/development/python-modules/debts/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  disabled = isPy27;
> +
> +  propagatedBuildInputs = [ jinja2 ];
> +
> +  checkInputs = [ pytest ];
> +
> +  # for some reason tests only work if the module is properly installed

Yes this is actually a problem in `buildPythonPackage`. We should remove the folder always or change directory.
