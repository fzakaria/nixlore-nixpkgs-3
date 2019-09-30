From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasmail: init at 2019-08-24
Date: Mon, 30 Sep 2019 12:40:30 +0000
Message-ID: <69866.rc329553766@nixpkgs.nixlore.dev>
In-Reply-To: <69866.rc329505429@nixpkgs.nixlore.dev>
References: <69866@nixpkgs.nixlore.dev> <69866.rc329505429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69866#discussion_r329553766
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/hasmail/default.nix b/pkgs/applications/networking/mailreaders/hasmail/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, pkgconfig
> +, gobject-introspection
> +, pango
> +, cairo
> +, gtk2

I get the error:

```
# pkg-config --cflags  -- gdk-2.0 gthread-2.0
Package gdk-2.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gdk-2.0.pc'
to the PKG_CONFIG_PATH environment variable
No package 'gdk-2.0' found
pkg-config: exit status 1
```

And according to `nix-locate gdk-2.0.pc`, only GTK 2 provides this file.
