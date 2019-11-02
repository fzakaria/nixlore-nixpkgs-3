From: "nschoe" <nschoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-launch-1.0 needs glib-networking for SSL/TLS support
Date: Sat, 02 Nov 2019 14:03:21 +0000
Message-ID: <72579.c549046678@nixpkgs.nixlore.dev>
In-Reply-To: <72579@nixpkgs.nixlore.dev>
References: <72579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72579#issuecomment-549046678
X-GitHub-Login: nschoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I finally managed to make it work.
I first looked for the `glib-networking` install dir with `echo $buildInputs | grep --color=auto glib-networking`. It gave me `/nix/store/6r6b6p3c7hyvgidlnlyqa1zrvh9ajm9d-glib-networking-2.62.1`.

Then I ran exported: `export GIO_MODULE_DIR=/nix/store/6r6b6p3c7hyvgidlnlyqa1zrvh9ajm9d-glib-networking-2.62.1/lib/gio/modules/`. From there everything works as it is supposed to be.

So... I have no idea how to port this to `glib-networking/default.nix`, but something must be done with `GIO_MODULE_DIR`.
