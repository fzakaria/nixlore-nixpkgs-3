From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sumo: init at 1.0.9 ( And other packages that sumo depends on)
Date: Fri, 27 Jul 2018 12:58:01 +0000
Message-ID: <43260.rc205763802@nixpkgs.nixlore.dev>
In-Reply-To: <43260.rc201927473@nixpkgs.nixlore.dev>
References: <43260@nixpkgs.nixlore.dev> <43260.rc201927473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43260#discussion_r205763802
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phonopy/default.nix b/pkgs/development/python-modules/phonopy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "23970ecdf698e743f9204711e8edfbb33c97667f5f88c7bda3322abbc91d0682";
> +  };
> +
> +  propagatedBuildInputs = [ numpy pyyaml matplotlib h5py ];
> +  
> +  checkPhase = ''
> +    cd test/phonopy
> +    ${python.interpreter} -m unittest discover -b

@dotlambda  I think we can keep it that way ? (couldn't get it to work with -s ....)
