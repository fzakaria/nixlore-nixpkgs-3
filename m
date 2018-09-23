From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sun, 23 Sep 2018 12:25:39 +0000
Message-ID: <47059.c423812792@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423812792
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `folks` isn't using `g-ir-scanner` to generate the gir files: https://gitlab.gnome.org/GNOME/folks/blob/master/folks/Makefile.am#L204. It sets `INTROSPECTION_GIRS` to the empty list. [The standard introspection makefile](https://gitlab.gnome.org/GNOME/gobject-introspection/blob/master/Makefile.introspection#L10) only generates gir files specified in the `INTROSPECTION_GIRS` list.

By default folks actually ships with prebuilt gir files. I'm still not sure how they actually are generated, but it happens somewhere in the buildPhase if building from scratch.
