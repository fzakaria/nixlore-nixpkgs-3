From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Wed, 30 Oct 2019 15:29:47 +0000
Message-ID: <61606.rc340688725@nixpkgs.nixlore.dev>
In-Reply-To: <61606.rc340686372@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev> <61606.rc340686372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#discussion_r340688725
X-GitHub-Login: jonringer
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

if it still requires jsonschema v2, then you'll have to wait for them to support jsonschema~=3.
