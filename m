From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-toolchain: init at 1.8-23.9.2019
Date: Fri, 24 Apr 2020 22:04:31 +0000
Message-ID: <85897.rc414889026@nixpkgs.nixlore.dev>
In-Reply-To: <85897.rc414545063@nixpkgs.nixlore.dev>
References: <85897@nixpkgs.nixlore.dev> <85897.rc414545063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85897#discussion_r414889026
X-GitHub-Login: NickHu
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

All signs point towards the correct license being GPLv2, including the `relocate_sdk.py` script in the root of the tarball. The contents of the distribution are two Linux sysroots (one which contains the cross-compile toolchain, and the other is the arm64 build target), so I really can't imagine this being something other than GPLv2. I'm happy for this to be merged, thanks!
