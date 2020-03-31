From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Tue, 31 Mar 2020 15:39:34 +0000
Message-ID: <78872.rc401014810@nixpkgs.nixlore.dev>
In-Reply-To: <78872.rc399492625@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev> <78872.rc399492625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#discussion_r401014810
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -1,57 +1,143 @@
> [...]
> +  postConfigure = ''
> +    popd
> +  '';
> +
> +  # Build C dependencies
> +  preBuild = ''
> +    pushd pyscf/lib/build
> +    export LD_LIBRARY_PATH=$(pwd)/lib/deps/include:$LD_LIBRARY_PATH

Yeah, I thought I needed it b/c pyscf was looking for a library on the path, and I thought it was getting put in that dir. builds fine without that export.
