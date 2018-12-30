From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.17.0a3 -> 2018-08-05
Date: Sun, 30 Dec 2018 09:01:47 +0000
Message-ID: <53040.rc244527963@nixpkgs.nixlore.dev>
In-Reply-To: <53040.rc244523710@nixpkgs.nixlore.dev>
References: <53040@nixpkgs.nixlore.dev> <53040.rc244523710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53040#discussion_r244527963
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
> @@ -1,27 +1,28 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  version = "2018-08-05";
>    pname = "vdirsyncer";
> -  name = pname + "-" + version;
> -  src = pythonPackages.fetchPypi {
> -    inherit pname version;
> -    sha256 = "1n7izfa5x9mh0b4zp20gd8qxfcca5wpjh834bsbi5pk6zam5pfdy";
> +  name = "${pname}-${version}";

Unfortunately only at the level of the derivation's attributes.  However here the `name` attribute is directly used a few lines further down.
