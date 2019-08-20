From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 16:44:17 +0000
Message-ID: <65480.rc315793778@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc308496425@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc308496425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315793778
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ++ lib.optional (enableKioPlugin == false) "-DNO_FILE_ITEM_ACTION_PLUGIN=ON"
> +    ++ lib.optional systemdSupport "-DSYSTEMD_SUPPORT=ON"
> +  ;
> +  # Without this hook, `make install` fails since it tries to write to ${qtbase.out}/lib/qt-<version>/...
> +  # This is kind of ugly, but it works and it'll probably be quicker then to
> +  # bother the author of this program as he's using arch Linux and he'll probably be surprised that we
> +  # modify the prefix or our packages and not using `make DESTDIR= install`.
> +  preInstall = ''

@timokau I hope it's O.K I'm just mentioning you after you've helped me with https://github.com/NixOS/nixpkgs/pull/65492 . I was hoping you can give your opinion on this as well. Thanks :)
