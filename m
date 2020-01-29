From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 22:10:48 +0000
Message-ID: <78772.rc372659073@nixpkgs.nixlore.dev>
In-Reply-To: <78772.rc372497289@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.rc372497289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372659073
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pproxy/default.nix b/pkgs/development/python-modules/pproxy/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # test suite doesn't use test runner. so need to run ``python ./tests/*``
> +  checkPhase = ''
> +    shopt -s extglob
> +    for f in /build/source/tests/!(${builtins.concatStringsSep "|" disabledTests}).py ; do
> +      echo "***Testing $f***"
> +      eval "python $f"
> +    done
> +  '';

I spent about 10 mins trying to get these tests to work with pytest, and I don't think it will work. they're just not designed for a test suite runner at all, and are only meant to be run with ``python $FILE``, due to function naming, requiring command line arguments, and having no ``if __name__ == "__main__"`` guards. Full notes below.
