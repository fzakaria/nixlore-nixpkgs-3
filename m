From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-toolchain: init at 1.8-23.9.2019
Date: Fri, 24 Apr 2020 21:09:02 +0000
Message-ID: <85897.rc414864459@nixpkgs.nixlore.dev>
In-Reply-To: <85897.rc414545063@nixpkgs.nixlore.dev>
References: <85897@nixpkgs.nixlore.dev> <85897.rc414545063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85897#discussion_r414864459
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

Oh, I saw `dontBuild = true` but thought maybe that was a hack because everything's actually getting done in `installPhase` (wasn't sure what the `install.sh` script actually does).

Okay, please just confirm you're satisfied with it and I'm happy to click the merge button.
