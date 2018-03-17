From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mal: init at 2018-03-01
Date: Sat, 17 Mar 2018 12:27:40 +0000
Message-ID: <36762.rc175256668@nixpkgs.nixlore.dev>
In-Reply-To: <36762.patch.5a144afafb77@nixpkgs.nixlore.dev>
References: <36762@nixpkgs.nixlore.dev> <36762.patch.5a144afafb77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36762#discussion_r175256668
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mal/default.nix b/pkgs/development/python-modules/mal/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +# tests currently fail on Python 3.6, try adding isPy36 when the next version
> +# after 0.3.2 is released
> +assert (isPy34 || isPy35);
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
