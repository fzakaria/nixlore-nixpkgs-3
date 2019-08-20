From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 17:04:11 +0000
Message-ID: <65480.rc315802350@nixpkgs.nixlore.dev>
In-Reply-To: <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315802350
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # Without this hook, `make install` fails since it tries to write to ${qtbase.out}/lib/qt-<version>/...
> +  # This is kind of ugly, but it works and it'll probably be quicker than to
> +  # bother the author of this program as he's using arch Linux and he'll probably be surprised that we
> +  # modify the prefix of our packages and not using `make DESTDIR= install`.
> +  preInstall = ''
> +    echo grepping for ${qtbase.out} as \$qtbase in install files inside the build directory
> +    grep -l -R ${qtbase.out}/lib/qt- | while read f; do
> +      substituteInPlace $f --replace ${qtbase.out} $out

`$f` should be quoted, could contain spaces.
