From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xvfb-run: clean up and update package
Date: Thu, 28 Nov 2019 16:51:42 +0000
Message-ID: <74499.rc351876807@nixpkgs.nixlore.dev>
In-Reply-To: <74499.rc351868408@nixpkgs.nixlore.dev>
References: <74499@nixpkgs.nixlore.dev> <74499.rc351868408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74499#discussion_r351876807
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
> @@ -1,29 +1,38 @@
> [...]
> -      --prefix PATH : ${stdenv.lib.makeBinPath [ getopt xorgserver xauth which utillinux gawk coreutils ]}
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ getopt xorgserver xauth utillinux gawk coreutils ]}
>    '';
>  
>    meta = with stdenv.lib; {
> +    description = "A wrapper for the Xvfb command which simplifies the task of running commands";
> +    homepage = src.meta.homepage +  "debian/local";
> +    license = licenses.mit;

Since the repository is a fork of the Xorg tree and the script itself has no license notice, it is distributed under the Xorg license, right?

The Xorg license is `a slight variant of the common MIT license form`.

The `xorg.xorgserver` package currently has no license (see https://nixos.org/nixos/packages.html?attr=xorg.xorgserver&channel=nixos-19.09) but the `xwayland` package build from the same source is declared a `licenses.mit` (see https://nixos.org/nixos/packages.html?attr=xwayland&channel=nixos-19.09), so I thought `licenses.mit` would be correct.

I didn't notice the GPL license in the manpage.

Which license is the correct one now?
