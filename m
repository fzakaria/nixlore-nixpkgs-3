From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] [wip] Various GNOME 3.26 libraries: update
Date: Sat, 04 Nov 2017 10:54:19 +0000
Message-ID: <30371.c341887909@nixpkgs.nixlore.dev>
In-Reply-To: <30371@nixpkgs.nixlore.dev>
References: <30371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30371#issuecomment-341887909
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next up is `gnome-documents` which just needs an updated version of `libgepub`, I think:
````
checking for version 0.4 of Gepub... no
configure: error: You do not have API version 0.4 of the GObject
Introspection bindings for the Gepub library.
Build a version from source, or find out what package to
install with one of these commands, depending on your system:
  apt-file search Gepub-0.4.typelib
  dnf provides \*/Gepub-0.4.typelib

builder for ‘/nix/store/220ld3qlzd9jsjbris0g5v3aaps8ps27-gnome-documents-3.24.3.drv’ failed with exit code 1
````
(That's the last failing dependency of `tests.gnome3`, AFAICT)
