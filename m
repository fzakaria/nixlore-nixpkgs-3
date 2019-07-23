From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Tue, 23 Jul 2019 17:42:11 +0000
Message-ID: <65035.rc306447483@nixpkgs.nixlore.dev>
In-Reply-To: <65035.patch.92a3c6891257@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev> <65035.patch.92a3c6891257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#discussion_r306447483
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysparse/default.nix b/pkgs/development/python-modules/pysparse/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sha256 = "1d5dw3cyf4b58rw72x5kg82j7x19dkiq6axffsgzyf7xj0vny1lr";
> +  };
> +
> +  hardeningDisable = [ "all" ];
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    blas

Does it need to link to the same blas as is used by numpy? There is the `numpy.blas` attribute.
