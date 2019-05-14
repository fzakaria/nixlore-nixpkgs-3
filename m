From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Tue, 14 May 2019 20:33:19 +0000
Message-ID: <61366.rc283987947@nixpkgs.nixlore.dev>
In-Reply-To: <61366.rc283505400@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.rc283505400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r283987947
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/default.nix b/pkgs/desktops/deepin/dde-file-manager/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +    qttools                 # build
> +    pkgconfig               # build
> +    deepin-gettext-tools    # build
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    avfs                   # recommended

What is the proper way of fixing the hard coded FHS path `/bin/bash` in `QString cmd = "/bin/bash"`?

And for `ps` in `args << "-c" << "ps -ax -o 'cmd'|grep '.avfs$'"`?
