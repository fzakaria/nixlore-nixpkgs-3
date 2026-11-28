From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: Improve meta.position accuracy
Date: Sat, 28 Nov 2026 13:39:25 +0000
Message-ID: <594068.rc4727231599@nixpkgs.nixlore.dev>
In-Reply-To: <594068.patch.c86b0f112f76@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev> <594068.patch.c86b0f112f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068#discussion_r4727231599
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128133925.RynN2RDumYMsD5BFrr1p59gAu2vdTPQ9orjTX4vaVhE@z>

> diff --git a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
> @@ -23,9 +23,11 @@
>        ...
>      }@attrs:
>      let
> +      pos = builtins.unsafeGetAttrPos "src" attrs;
>        drv = stdenv.mkDerivation (
>          attrs
>          // {
> +          inherit pos;

`pos` passed by the caller is silently replaced, the same goes for qt5 `qtModule`, php `mkExtension` and `vscode-utils.nix`
