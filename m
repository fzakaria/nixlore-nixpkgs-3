From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-extras: 4.7.0 -> 5.0.0
Date: Sun, 10 Nov 2019 22:15:09 +0000
Message-ID: <70210.rc344518515@nixpkgs.nixlore.dev>
In-Reply-To: <70210.patch.6d9280ea0f71@nixpkgs.nixlore.dev>
References: <70210@nixpkgs.nixlore.dev> <70210.patch.6d9280ea0f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70210#discussion_r344518515
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-extras/default.nix b/pkgs/applications/version-management/git-and-tools/git-extras/default.nix
> @@ -1,16 +1,22 @@
> [...]
>  
> +  preInstall = ''
> +    patchShebangs .
> +  '';
> +
>    installFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];
>  
>    postInstall = ''

This is only installing the zsh completion, but there's a bash one too. However it looks like `make install` installs the bash completion (but not the zsh one). Can we add a comment here explaining that the bash completion is already handled by `make install`?
