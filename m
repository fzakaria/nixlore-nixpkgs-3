From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: Fix-up paths to gio binary
Date: Tue, 16 Oct 2018 11:29:42 +0000
Message-ID: <48548.r165110291@nixpkgs.nixlore.dev>
In-Reply-To: <48548@nixpkgs.nixlore.dev>
References: <48548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48548#pullrequestreview-165110291
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of current nixos-unstable, `gio` is in `glib.bin`, not `glib.dev`:
```
$ ls $(nix-build '<nixpkgs>' -A glib.bin --no-out-link)/bin
gapplication  gdbus  gio  gsettings

$ ls $(nix-build '<nixpkgs>' -A glib.dev --no-out-link)/bin
gdbus-codegen  gio-querymodules  glib-compile-resources  glib-compile-schemas  glib-genmarshal  glib-gettextize  glib-mkenums  gobject-query  gresource  gtester  gtester-report
```
