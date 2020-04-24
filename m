From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-toolchain: init at 1.8-23.9.2019
Date: Fri, 24 Apr 2020 20:13:55 +0000
Message-ID: <85897.rc414836149@nixpkgs.nixlore.dev>
In-Reply-To: <85897.rc414545063@nixpkgs.nixlore.dev>
References: <85897@nixpkgs.nixlore.dev> <85897.rc414545063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85897#discussion_r414836149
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

Thanks for the details!

I doubt I know more than you about conventions for nixpkgs (I'm mostly just a user), so don't let me block you (you have power to merge, right?), but here are things to consider doing before merging:
* Please add a comment somewhere saying it's a binary distribution (kind of hard to tell what's going on here otherwise).
* Would it make sense to rename the expression to end in "-bin" or something, e.g. remarkable-toolchain-bin? I'm not sure if there's a convention for binary packages but I think I remember there was a `firefox-bin` at some point. My default expectation is that expressions are for building from source.
* I wonder if it would be safer to set the licence to `unfree` or `unfreeRedistributable` with a comment saying it's probably GPL?  I don't know what the risks are for associating the wrong licence.

Thanks for your contribution!
