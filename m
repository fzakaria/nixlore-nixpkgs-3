From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pythonparser: init at 1.3
Date: Tue, 29 Jan 2019 22:00:52 +0000
Message-ID: <54231.rc252035934@nixpkgs.nixlore.dev>
In-Reply-To: <54231.rc251889676@nixpkgs.nixlore.dev>
References: <54231@nixpkgs.nixlore.dev> <54231.rc251889676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54231#discussion_r252035934
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonparser/default.nix b/pkgs/development/python-modules/pythonparser/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, regex
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pythonparser";
> +  version = "1.3";
> +
> +  disabled = pythonAtLeast "3.7";

On the other hand, as it builds and tests on Python 3.6, it still has value there, even though it might only be able to parse 3.5-compatible source. If someone tries to use it on sourcecode it doesn't understand, they will get errors, but if they don't, it can be installed together with some hypothetical 3.6-only package they might need.
