From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use Open Watcom to build VirtualBox BIOS
Date: Thu, 23 Apr 2020 08:43:56 +0000
Message-ID: <85772.rc413628781@nixpkgs.nixlore.dev>
In-Reply-To: <85772.patch.c26e7f9aac4a@nixpkgs.nixlore.dev>
References: <85772@nixpkgs.nixlore.dev> <85772.patch.c26e7f9aac4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85772#discussion_r413628781
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom-bin/default.nix b/pkgs/development/compilers/open-watcom-bin/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  # We execute the installer in qemu-user, because otherwise the
> +  # installer fails to open itself due to a failed stat() call. This
> +  # seems like an incompatibility of new Linux kernels to run this
> +  # ancient binary.
> +  installExpectScript = writeScriptBin "perform-ow-install" ''
> +    #!${expect}/bin/expect -f
> +
> +    spawn env TERMINFO=${ncurses}/share/terminfo TERM=vt100 qemu-i386 [lindex $argv 0]

As `expect` and `ncurses` are addressed via their absolute store paths, i would find it cleaner if the same thing happened with qemu, too, instead of assuming that it comes from the environment. 

If then the `installExpectScript` would be a `writeScript`, it could be directly called like `${installExpectScript} install-bin` and we would not need any `nativeBuildInputs` any longer. I would prefer that just like i prefer to limit the scope of variables in normal programming.
