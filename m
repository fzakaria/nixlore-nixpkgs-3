From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: Improve meta.position accuracy
Date: Fri, 11 Dec 2026 16:14:01 +0000
Message-ID: <594068.rc4890436894@nixpkgs.nixlore.dev>
In-Reply-To: <594068.rc4727231599@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev> <594068.rc4727231599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068#discussion_r4890436894
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211161401.kwy0hjfmnFhJVxb0sAroh7Ls_PmC4P7pL7z1EhVF0ew@z>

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

Oh, you've fixed that already, thanks
