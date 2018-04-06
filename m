From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: init at 2018-04-06
Date: Fri, 06 Apr 2018 10:26:49 +0000
Message-ID: <38502.rc179718125@nixpkgs.nixlore.dev>
In-Reply-To: <38502.rc179715423@nixpkgs.nixlore.dev>
References: <38502@nixpkgs.nixlore.dev> <38502.rc179715423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38502#discussion_r179718125
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    mkdir -p $out/share/pwndbg
> +    cp -r *.py pwndbg $out/share/pwndbg
> +    makeWrapper ${gdb}/bin/gdb $out/bin/pwndbg \
> +      --add-flags "-q -x $out/share/pwndbg/gdbinit.py"
> +  '';
> +
> +  preFixup = ''
> +    sed -i "/import sys/a import sys; sys.path.insert(0, '$PYTHONPATH'.split(':'))" \

For me, it doesn't work with the insert. Maybe you have the packages already installed in your global python env? I'll push the fix.
