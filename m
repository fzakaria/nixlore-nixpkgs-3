From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dia:_2017-06-22_=E2=86=92_2020-04-07?=
Date: Tue, 07 Apr 2020 20:21:38 +0000
Message-ID: <84555.rc405087936@nixpkgs.nixlore.dev>
In-Reply-To: <84555.rc405030958@nixpkgs.nixlore.dev>
References: <84555@nixpkgs.nixlore.dev> <84555.rc405030958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84555#discussion_r405087936
X-GitHub-Login: jtojnar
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

Hmm, I can still grep `GtkosxApplication` in the source code. Looks like `HAVE_MAC_INTEGRATION` was not ported to Meson.
