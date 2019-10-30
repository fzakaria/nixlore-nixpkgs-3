From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Wed, 30 Oct 2019 15:44:09 +0000
Message-ID: <61606.rc340697936@nixpkgs.nixlore.dev>
In-Reply-To: <61606.rc340686372@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev> <61606.rc340686372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#discussion_r340697936
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, jinja2
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nbdime";
> +  version = "1.0.6";
> +  disabled = !isPy3k;
> +  jsonschema = callPackage ../poetry/jsonschema.nix;

@jonringer this package requires jsonschema 3, but many other packages require 2. nixpkgs currently only has jsonschema 2. I think this is a similar case to poetry as most people will use nbdime for the command line diff commands on Jupyter notebooks. Originally this pull request bumped jsonschema but it seemed to break lots of other pacakages
