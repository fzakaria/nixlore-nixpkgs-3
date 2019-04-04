From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: remove gpg symlink
Date: Thu, 04 Apr 2019 02:49:43 +0000
Message-ID: <57946.rc272000944@nixpkgs.nixlore.dev>
In-Reply-To: <57946.patch.9de07305b4ac@nixpkgs.nixlore.dev>
References: <57946@nixpkgs.nixlore.dev> <57946.patch.9de07305b4ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57946#discussion_r272000944
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
> @@ -19,19 +22,15 @@ stdenv.mkDerivation rec {
> [...]
>      install -Dm755 tomb       $out/bin/tomb
>      install -Dm644 doc/tomb.1 $out/share/man/man1/tomb.1
>  
> -    ln -s ${gnupg}/bin/gpg $out/bin/gpg
> -
>      wrapProgram $out/bin/tomb \
> -      --prefix PATH : $out/bin:${lib.makeBinPath [ cryptsetup gettext pinentry ]}
> +      --prefix PATH : $out/bin:${lib.makeBinPath [ sudo cryptsetup gettext gnupg pinentry utillinux e2fsprogs ]}

```sudo``` here is not going to work as explained by @Mic92. On NixOS the path to sudo is ```/run/wrappers/bin/sudo``` so you have to tag that on manually instead of using ```makeBinPath```.
