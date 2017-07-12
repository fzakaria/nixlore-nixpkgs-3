From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ring-daemon: init at 2017-07-11
Date: Wed, 12 Jul 2017 16:58:55 +0000
Message-ID: <27311.rc127011643@nixpkgs.nixlore.dev>
In-Reply-To: <27311.rc126807519@nixpkgs.nixlore.dev>
References: <27311@nixpkgs.nixlore.dev> <27311.rc126807519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27311#discussion_r127011643
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix b/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    ./autogen.sh
> +  '';
> +
> +  postInstall = ''
> +    mkdir $out/bin
> +    ln -s $out/lib/ring/dring $out/bin/dring
> +    cp -R ./tools/dringctrl/ $out/
> +    echo -e "#!${bash}/bin/bash\n${python}/bin/python $out/dringctrl/dringctrl.py \"\$@\"" > $out/bin/dringctrl

It wasn't automatically patching the shebang, and the python file needs the other files in dringctrl to run, so I copied the whole thing into $out and then symlinked it into $out/bin/. I also had to manually change the shebang as `patchShebangs` wasn't doing anything.
