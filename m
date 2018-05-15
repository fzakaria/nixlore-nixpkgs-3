From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gams: init at 25.02
Date: Tue, 15 May 2018 12:49:55 +0000
Message-ID: <39603.rc188273419@nixpkgs.nixlore.dev>
In-Reply-To: <39603.rc186256020@nixpkgs.nixlore.dev>
References: <39603@nixpkgs.nixlore.dev> <39603.rc186256020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39603#discussion_r188273419
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gams/default.nix b/pkgs/tools/misc/gams/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +        mkdir -p "$out/bin"
> +        cp -a * "$out/"
> +        ${if license != null then "cp ${license} \"$out/gamslice.txt\"" else ""}
> +        ${if optgams != null then "cp ${optgams} \"$out/optgams.def\"" else ""}
> +        ln -s $out/optgams.def $out/bin/optgams.def
> +        ln -s $out/libjoatdclib64.so $out/bin/libjoatdclib64.so
> +        ln -s $out/libgmdcclib64.so $out/bin/libgmdcclib64.so
> +        ln -s $out/libgdxdclib64.so $out/bin/libgdxdclib64.so

try running the gams binary, but I can try running it
