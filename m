From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-toolchain: init at 1.8-23.9.2019
Date: Fri, 24 Apr 2020 12:41:24 +0000
Message-ID: <85897.rc414545063@nixpkgs.nixlore.dev>
In-Reply-To: <85897.patch.540bbf43a6d0@nixpkgs.nixlore.dev>
References: <85897@nixpkgs.nixlore.dev> <85897.patch.540bbf43a6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85897#discussion_r414545063
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/remarkable/remarkable-toolchain/default.nix b/pkgs/development/tools/misc/remarkable/remarkable-toolchain/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    patchShebangs install-toolchain.sh
> +    sed -i -e '3,9d' install-toolchain.sh # breaks PATH
> +    sed -i 's|PYTHON=.*$|PYTHON=${python3}/bin/python|' install-toolchain.sh
> +    ./install-toolchain.sh -D -y -d $out

Can you say a bit about what this is doing, e.g. in a comment here? Does this build from source or is it a binary distribution? It's a bit awkward for me to take a look myself, as unpacking a shar archive requires a lot of trust.

Also, could you add a comment somewhere in this file linking to the source in some browsable form? Immediate motivation is that I was trying to double-check the licence meta field and am sort of stuck, but I think it would be helpful more generally.
