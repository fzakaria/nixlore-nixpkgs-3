From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmlcopyeditor: init at 1.2.1.3
Date: Sun, 18 Nov 2018 12:21:03 +0000
Message-ID: <38545.rc234442124@nixpkgs.nixlore.dev>
In-Reply-To: <38545.patch.b0e2187ddfc7@nixpkgs.nixlore.dev>
References: <38545@nixpkgs.nixlore.dev> <38545.patch.b0e2187ddfc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38545#discussion_r234442124
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/xmlcopyeditor/xmlcopyeditor.patch b/pkgs/applications/editors/xmlcopyeditor/xmlcopyeditor.patch
> @@ -0,0 +1,36 @@
> [...]
> + # the application source, library search path, and link libraries
> + xmlcopyeditor_SOURCES = aboutdialog.cpp associatedialog.cpp binaryfile.cpp \
> +@@ -357,7 +357,7 @@ EXTRA_DIST = \
> + 	$(srcdir)/xmlcopyeditor.rc \
> + 	$(srcdir)/xmlschemaparser.cpp
> +
> +-AM_CPPFLAGS = -I/usr/include/libxml2 $(ENCHANT_CFLAGS) $(GTK_CFLAGS)
> ++AM_CPPFLAGS = -I$(CPLUS_INCLUDE_PATH) $(ENCHANT_CFLAGS) $(GTK_CFLAGS)

Opened an issue about this: https://sourceforge.net/p/xml-copy-editor/bugs/222/
