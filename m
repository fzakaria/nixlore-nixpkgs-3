From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Wed, 30 Oct 2019 15:49:29 +0000
Message-ID: <61606.rc340701385@nixpkgs.nixlore.dev>
In-Reply-To: <61606.rc340686372@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev> <61606.rc340686372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#discussion_r340701385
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

should be able to just import it like any other package
