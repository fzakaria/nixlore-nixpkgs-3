From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Thu, 19 Mar 2020 22:25:40 +0000
Message-ID: <69130.rc395353734@nixpkgs.nixlore.dev>
In-Reply-To: <69130.rc395316298@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev> <69130.rc395316298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#discussion_r395353734
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -475,6 +475,20 @@ self: super: {
>        };
>      });
>  
> +  vimacs = super.vimacs.overrideAttrs(old: {
> +    buildPhase = ''
> +      substituteInPlace bin/vim \
> +        --replace '/usr/bin/vim' 'vim' \

It's not quite that easy.  The way this is typically installed by a user (outside of Nix) is to add `$myscriptdir` to the user's PATH.  But inside the project's bin folder is `vim` and `gvim` so those would cause infinite recursion unless it knows the actual underlying path of the original vim installation.

(for more information, you can see here: https://github.com/andrep/vimacs/blob/master/doc/vimacs.txt)
