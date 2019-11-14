From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gstreamer 1.16.1
Date: Thu, 14 Nov 2019 00:52:45 +0000
Message-ID: <70690.rc346079834@nixpkgs.nixlore.dev>
In-Reply-To: <70690.rc346049477@nixpkgs.nixlore.dev>
References: <70690@nixpkgs.nixlore.dev> <70690.rc346049477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70690#discussion_r346079834
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
> @@ -1,43 +1,46 @@
> [...]
> -    ++ optional withSystemLibav libav
> -    ;
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    gettext
> +    pkgconfig
> +    python

Yup, for installing pre-commit hook:

https://gitlab.freedesktop.org/gstreamer/gst-libav/blob/07f33470b34c6677b614e543a6d8f8cf0a7ce7e3/meson.build#L191-192

Bleh.
