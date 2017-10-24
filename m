From: "ylwghst" <ylwghst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notify-desktop: init at 0.2.0
Date: Tue, 24 Oct 2017 01:18:58 +0000
Message-ID: <30747.rc146433503@nixpkgs.nixlore.dev>
In-Reply-To: <30747.rc146432915@nixpkgs.nixlore.dev>
References: <30747@nixpkgs.nixlore.dev> <30747.rc146432915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30747#discussion_r146433503
X-GitHub-Login: ylwghst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/notify-desktop/default.nix b/pkgs/tools/misc/notify-desktop/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  install -m 755 bin/notify-desktop $out/bin/notify-desktop'';
> +
> +  meta = with stdenv.lib; {
> +    description = "Little application that lets you send desktop notifications with one command.";
> +    longDescription = "It's basically clone of notify-send from libnotify, but it supports reusing notifications on screen by passing its ID. It also does not use any external dependencies (except from libdbus of course).";
> +    homepage = "https://github.com/nowrep/notify-desktop";
> +    license = licenses.gpl2;
> +    platforms = platforms.all;

Dbus it's not part of macos however it can run on macos too.
The dbus packages has `platforms.unix`
I actually don't know if dbus can be successfully built with nix on macos.
