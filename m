From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: init at 1.1.1
Date: Tue, 29 Oct 2019 00:13:02 +0000
Message-ID: <71259.rc339846863@nixpkgs.nixlore.dev>
In-Reply-To: <71259.patch.e0ec7b7359ff@nixpkgs.nixlore.dev>
References: <71259@nixpkgs.nixlore.dev> <71259.patch.e0ec7b7359ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71259#discussion_r339846863
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obinskit/default.nix b/pkgs/applications/misc/obinskit/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    install $src/v8_context_snapshot.bin $out/opt/obinskit/
> +    install $src/blink_image_resources_200_percent.pak $out/opt/obinskit/
> +    install $src/content_resources_200_percent.pak $out/opt/obinskit/
> +    install $src/content_shell.pak $out/opt/obinskit/
> +    install $src/ui_resources_200_percent.pak $out/opt/obinskit/
> +    install $src/views_resources_200_percent.pak $out/opt/obinskit/
> +    cp -r $src/resources $out/opt/obinskit/
> +    cp -r $src/locales $out/opt/obinskit/

By setting the sourceRoot all these files will be in $CWD so you can drop `$src/` everywhere.
