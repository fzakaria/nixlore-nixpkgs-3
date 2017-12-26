From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: make gstreamer and pdfjs configurable
Date: Tue, 26 Dec 2017 21:31:41 +0000
Message-ID: <33074.rc158741499@nixpkgs.nixlore.dev>
In-Reply-To: <33074.rc158738577@nixpkgs.nixlore.dev>
References: <33074@nixpkgs.nixlore.dev> <33074.rc158738577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33074#discussion_r158741499
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -1,9 +1,15 @@
> [...]
> +, makeWrapper, wrapGAppsHook, qtbase, pyqt5, jinja2, pygments
> +, pyyaml, pypeg2, pyopengl, cssutils, glib_networking, asciidoc
> +, docbook_xml_dtd_45, docbook_xsl, libxml2, libxslt, attrs
> +, gst-plugins-base ? null
> +, gst-plugins-good ? null
> +, gst-plugins-bad  ? null
> +, gst-plugins-ugly ? null
> +, gst-libav        ? null

I meant to add an assert ` !=null`. I just gave a look at all-packages.nix: the package is called with arguments `inherit (gst_all_1) [...]` (and the same for python packages) so they are always defined? Is it good practice or should I remove it and use `gst_all_1` inside the expression?
