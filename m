From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: Improve meta.position accuracy
Date: Fri, 11 Dec 2026 14:34:03 +0000
Message-ID: <594068.rc4889123406@nixpkgs.nixlore.dev>
In-Reply-To: <594068.rc4727231599@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev> <594068.rc4727231599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068#discussion_r4889123406
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211143403.1FtzlMumKqIhnqE0k5ZuMHgg3XaPOfQlfca-ICI9gns@z>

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

I went through all of them except for `vscode-utils.nix` where attrs was a fixed set of attributes (neither carrying position information). The `attrs` capture exists only to retrieve the position of the original attribute declaration. Nothing is being shadowed there.
