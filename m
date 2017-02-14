From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aenum: Init at 1.4.7
Date: Tue, 14 Feb 2017 01:58:45 +0000
Message-ID: <22748.rc100945484@nixpkgs.nixlore.dev>
In-Reply-To: <22748.patch.665a80ebcfc6@nixpkgs.nixlore.dev>
References: <22748@nixpkgs.nixlore.dev> <22748.patch.665a80ebcfc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22748#discussion_r100945484
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aenum/default.nix b/pkgs/development/python-modules/aenum/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "aenum";
> +  version = "1.4.7";
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;

does fetchPypi take pname? Should this buildPythonPackage call be embedded directly in python-packages.nix?
