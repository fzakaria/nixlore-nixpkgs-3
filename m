From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-go: use npm module
Date: Wed, 15 Apr 2020 09:48:46 +0000
Message-ID: <82723.rc408717955@nixpkgs.nixlore.dev>
In-Reply-To: <82723.rc405700394@nixpkgs.nixlore.dev>
References: <82723@nixpkgs.nixlore.dev> <82723.rc405700394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82723#discussion_r408717955
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -121,9 +121,13 @@ self: super: {
>  
>    coc-go = super.coc-go.overrideAttrs(old: {
>      preFixup = ''
> -      substituteInPlace "$out"/share/vim-plugins/coc-go/src/utils/tools.ts \
> +      substituteInPlace "$out"/share/vim-plugins/coc-go/lib/utils/tools.js \

Should be fixed now!
