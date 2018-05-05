From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gams: init at 25.02
Date: Sat, 05 May 2018 08:04:42 +0000
Message-ID: <39603.rc186256020@nixpkgs.nixlore.dev>
In-Reply-To: <39603.patch.9668a66948cf@nixpkgs.nixlore.dev>
References: <39603@nixpkgs.nixlore.dev> <39603.patch.9668a66948cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39603#discussion_r186256020
X-GitHub-Login: Mic92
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

I expanded the rpath to include this. I did not saw any missing libraries. How can I test this works?
