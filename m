From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmath: init at 1.3.1.2
Date: Tue, 10 Apr 2018 11:22:42 +0000
Message-ID: <37462.rc180383915@nixpkgs.nixlore.dev>
In-Reply-To: <37462.rc179923572@nixpkgs.nixlore.dev>
References: <37462@nixpkgs.nixlore.dev> <37462.rc179923572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37462#discussion_r180383915
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitmath/default.nix b/pkgs/development/python-modules/bitmath/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.3.1.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1k8d1wmxqjc8cqzaixpxf45k6dl1kqhblr0g4wyjl0qa18q8wasd";
> +  };
> +
> +  doCheck = ! isPy36; # progressbar is incompatible with Py3?

 I must admit, I'm a bit confused about the difference between `progressbar`, `progressbar231`, and `progressbar33`.  They seem to be just different versions of the same package?  Their description text is exactly the same.  Is this a Python convention I'm unaware of?
