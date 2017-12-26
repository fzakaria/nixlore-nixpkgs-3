From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: make gstreamer and pdfjs configurable
Date: Tue, 26 Dec 2017 20:41:25 +0000
Message-ID: <33074.rc158738577@nixpkgs.nixlore.dev>
In-Reply-To: <33074.patch.8d2ff1e8cc46@nixpkgs.nixlore.dev>
References: <33074@nixpkgs.nixlore.dev> <33074.patch.8d2ff1e8cc46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33074#discussion_r158738577
X-GitHub-Login: grahamc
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

No need for these to be `? null` I think?
