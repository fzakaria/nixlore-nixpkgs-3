From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: init at 2018-04-06
Date: Fri, 06 Apr 2018 07:38:33 +0000
Message-ID: <38502.rc179680811@nixpkgs.nixlore.dev>
In-Reply-To: <38502.patch.2ed8e7a0f92b@nixpkgs.nixlore.dev>
References: <38502@nixpkgs.nixlore.dev> <38502.patch.2ed8e7a0f92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38502#discussion_r179680811
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cp -r *.py pwndbg $out/share/pwndbg
> +    makeWrapper ${gdb}/bin/gdb $out/bin/pwndbg \
> +      --add-flags "-q -x $out/share/pwndbg/gdbinit.py"
> +  '';
> +
> +  preFixup = ''
> +    sed -i "/import sys/a import sys; sys.path.extend('$PYTHONPATH'.split(':'))" \
> +      $out/share/pwndbg/gdbinit.py

@FRidh if there is a more appropriate method to inject PYTHONPATH in a non-script, let me know.
