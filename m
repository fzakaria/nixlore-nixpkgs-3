From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-toolchain: init at 1.8-23.9.2019
Date: Fri, 24 Apr 2020 20:25:30 +0000
Message-ID: <85897.rc414842114@nixpkgs.nixlore.dev>
In-Reply-To: <85897.rc414545063@nixpkgs.nixlore.dev>
References: <85897@nixpkgs.nixlore.dev> <85897.rc414545063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85897#discussion_r414842114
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

Thanks for your review. I thought it was clear that it's not built from source from `dontBuild = true;` As far as I'm aware, there is no such `-bin` convention in nixpkgs (I've gotten binary packages merged that don't adhere to such a convention - I believe this is especially true when source is not available). One of the problems with setting the license to `unfree` is that it doesn't get built by hydra, so when a user tries to install the package they'll have to download the source tarball and then build it, using ~ 2x more disk space than necessary. I'm fairly confident that it must be some sort of GPL-ish license, but you're right that I should seek to confirm the details.

> (you have power to merge, right?)

Nope!
