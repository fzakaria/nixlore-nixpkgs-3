From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-25-macport: init at 25.1-mac-6.0
Date: Mon, 19 Sep 2016 12:40:34 +0000
Message-ID: <18363.rc79381220@nixpkgs.nixlore.dev>
In-Reply-To: <18363.rc78818110@nixpkgs.nixlore.dev>
References: <18363@nixpkgs.nixlore.dev> <18363.rc78818110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18363#discussion_r79381220
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-25/macport-25.1.nix b/pkgs/applications/editors/emacs-25/macport-25.1.nix
> @@ -0,0 +1,90 @@
> [...]
> +    mv $sourceRoot $name
> +    tar xzf $macportSrc
> +    mv $name $sourceRoot
> +  '';
> +
> +  postPatch = ''
> +    patch -p1 < patch-mac
> +    sed -i 's|/usr/share/locale|${gettext}/share/locale|g' lisp/international/mule-cmds.el

Added in 5035acf51366100c2563b800178f3da1f2dfcb52
