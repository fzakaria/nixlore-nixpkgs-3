From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim-plugins: Added more vim plugins
Date: Sat, 13 Apr 2019 22:20:37 +0000
Message-ID: <56250.rc275134427@nixpkgs.nixlore.dev>
In-Reply-To: <56250.patch.554ee4e6b868@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev> <56250.patch.554ee4e6b868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250#discussion_r275134427
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -147,6 +148,15 @@ self: super: {
> [...]
>    });
>  
> +  deoplete-tabnine = super.deoplete-tabnine.overrideAttrs(old: {
> +    postPatch = ''
> +      substituteInPlace rplugin/python3/deoplete/sources/tabnine.py \
> +        --replace "path = get_tabnine_path(binary_dir)" "path = ${lib.getBin tabnine}/bin/TabNine"
> +    '';
> +    dependencies = with super; [ tabnine ];

`dependencies` is for vim dependencies, no need to add tabnine there. The fact that you patched `tabnine.py` to refer to the tabnine package automatically makes it a dependency.
