From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.16.6 -> 2.18.0
Date: Sat, 28 Oct 2017 12:08:07 +0000
Message-ID: <29796.rc147552953@nixpkgs.nixlore.dev>
In-Reply-To: <29796.rc140998722@nixpkgs.nixlore.dev>
References: <29796@nixpkgs.nixlore.dev> <29796.rc140998722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29796#discussion_r147552953
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/2.18.nix b/pkgs/development/libraries/webkitgtk/2.18.nix
> @@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
>  
>    # XXX: WebKit2 missing include path for gst-plugins-base.
>    # Filled: https://bugs.webkit.org/show_bug.cgi?id=148894
> -  NIX_CFLAGS_COMPILE = "-I${gst-plugins-base.dev}/include/gstreamer-1.0"
> +  NIX_CFLAGS_COMPILE = "-I${gst-plugins-base.dev}/include/gstreamer-1.0 -I${gst-plugins-bad}/include/gstreamer-1.0"

Yep, that should have rang a bell. I was just stupid. I'd even been thinking about this needing to go to staging, yet, it didn't occur to me, to look there.
