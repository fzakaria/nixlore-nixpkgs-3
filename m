From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Tue, 19 Feb 2019 22:23:48 +0000
Message-ID: <55422.rc258256245@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc257514056@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc257514056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r258256245
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/binary.nix b/pkgs/tools/misc/ethminer/binary.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mv -v ethminer $out/bin
> +    patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2 $out/bin/ethminer
> +    patchelf --set-rpath $(pwd):${stdenv.cc.libc}/lib $out/bin/ethminer
> +    wrapProgram $out/bin/ethminer --set LD_LIBRARY_PATH "/run/opengl-driver/lib:/run/opengl-driver-32/lib"
> +  '';
> +
> +  dontStrip = true;
> +

removed
