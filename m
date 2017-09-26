From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.16.6 -> 2.18.0
Date: Tue, 26 Sep 2017 09:10:34 +0000
Message-ID: <29796.rc140998722@nixpkgs.nixlore.dev>
In-Reply-To: <29796.patch.cbfeb4d8f6d3@nixpkgs.nixlore.dev>
References: <29796@nixpkgs.nixlore.dev> <29796.patch.cbfeb4d8f6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29796#discussion_r140998722
X-GitHub-Login: jtojnar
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

This should not be necessary, the bug was already fixed, see https://github.com/jtojnar/nixpkgs/commit/3b4df8dd1fa4840c7e2f9264c9e30b31ffceb973
