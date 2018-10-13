From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dopy: refactor move to python-modules
Date: Sat, 13 Oct 2018 08:03:24 +0000
Message-ID: <48164.rc224953077@nixpkgs.nixlore.dev>
In-Reply-To: <48164.patch.e47a7f89daa1@nixpkgs.nixlore.dev>
References: <48164@nixpkgs.nixlore.dev> <48164.patch.e47a7f89daa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48164#discussion_r224953077
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dopy/default.nix b/pkgs/development/python-modules/dopy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ requests six ];
> +
> +  meta = with pkgs.lib; {
> +    description = "Digital Ocean API python wrapper";
> +    homepage = "https://github.com/Wiredcraft/dopy";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lihop ];
> +    platforms = platforms.all;

Don't set platforms, it is set by buildPythonPackage
