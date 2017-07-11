From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ring-daemon: init at 2017-07-11
Date: Tue, 11 Jul 2017 21:04:21 +0000
Message-ID: <27311.rc126807519@nixpkgs.nixlore.dev>
In-Reply-To: <27311.patch.484df87ab13f@nixpkgs.nixlore.dev>
References: <27311@nixpkgs.nixlore.dev> <27311.patch.484df87ab13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27311#discussion_r126807519
X-GitHub-Login: joachifm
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

What about patching the python interpreter path directly into the script instead of this indirection? Wrappers are best avoided if at all possible.
