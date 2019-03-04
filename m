From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.tensorflow: 1.11 -> 1.13.1
Date: Mon, 04 Mar 2019 09:09:16 +0000
Message-ID: <56669.rc261971048@nixpkgs.nixlore.dev>
In-Reply-To: <56669.patch.e5ea929fac03@nixpkgs.nixlore.dev>
References: <56669@nixpkgs.nixlore.dev> <56669.patch.e5ea929fac03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56669#discussion_r261971048
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
> @@ -22,13 +23,15 @@ buildPythonPackage rec {
> [...]
>      python = "py2";
>      sha256 = "1mkyb5gn952i4s7fmc9ay4yh74ysrqbiqna6dl1qmahjpbaavbf5";
>    }));
>  
> -  propagatedBuildInputs = [ numpy werkzeug protobuf markdown grpcio ] ++ lib.optional (!isPy3k) futures;
> +  propagatedBuildInputs = [ numpy werkzeug protobuf
> +                            markdown
> +                            grpcio absl-py ]; # ++ lib.optional (!isPy3k) futures;

Why is this commented out?
