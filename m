From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Wed, 15 May 2019 13:47:21 +0000
Message-ID: <61366.rc284263547@nixpkgs.nixlore.dev>
In-Reply-To: <61366.rc284060277@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.rc284060277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r284263547
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/default.nix b/pkgs/desktops/deepin/dde-file-manager/default.nix
> @@ -0,0 +1,250 @@
> [...]
> +
> +  preBuild = ''
> +    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:${zlib}/lib";
> +    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:${libX11}/lib";
> +  '';
> +
> +  postInstall = ''
> +    # shebang will be fixed in fixup pahse only if file is executable

Fixed.
