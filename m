From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aenum: Init at 1.4.7
Date: Tue, 14 Feb 2017 07:33:41 +0000
Message-ID: <22748.rc100973270@nixpkgs.nixlore.dev>
In-Reply-To: <22748.rc100945484@nixpkgs.nixlore.dev>
References: <22748@nixpkgs.nixlore.dev> <22748.rc100945484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22748#discussion_r100973270
X-GitHub-Login: FRidh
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

@grahamc `fetchPypi` is a new helper, taking `pname`, `version`, and optionally `format` along with some extra arguments in case `format = "wheel"`.

New expressions are preferably put in separate files in `python-modules`. `python-packages.nix` is getting too big. This is correct now @vrthra
