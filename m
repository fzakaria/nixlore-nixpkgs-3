From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dia:_2017-06-22_=E2=86=92_2020-04-07?=
Date: Tue, 07 Apr 2020 21:03:48 +0000
Message-ID: <84555.rc405111562@nixpkgs.nixlore.dev>
In-Reply-To: <84555.rc405030958@nixpkgs.nixlore.dev>
References: <84555@nixpkgs.nixlore.dev> <84555.rc405030958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84555#discussion_r405111562
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dia/default.nix b/pkgs/applications/graphics/dia/default.nix
> @@ -1,37 +1,69 @@
> [...]
> +    glib
> +    gtk2
> +    libxml2
> +    python2
> +    zlib
> +    cairo
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    gtk-mac-integration-gtk2

Strangely enough, old dia also doesn't have the bug:

https://user-images.githubusercontent.com/245573/78719221-94f8b480-78f1-11ea-9221-ed06863bb4e8.png

And it does use the system menubar, like it's supposed to do with gtk-mac-integration.
