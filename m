From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: Unable to open (Drawing|Annotating)Tools XML when being run via nix-shell
Date: Wed, 01 Nov 2017 22:49:39 +0000
Message-ID: <30977.c341266436@nixpkgs.nixlore.dev>
In-Reply-To: <30977@nixpkgs.nixlore.dev>
References: <30977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30977#issuecomment-341266436
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Just a quick thought, (maybe needs some more time to think about it):

Couldn't we construct a `QT_PLUGIN_PATH` of all `buildInputs` providing Qt plugins, similar to how it's done with `PYTHONPATH`, and additionally add a path containing links to "cooperating Qt plugins of the same environment" (not sure if `QTDIR/plugins` is scoped enough)?

In that way, discovery of non-essential plugins (no buildInputs) should still be possible using the "shared `QT_PLUGIN_PATH`", and essential plugins will be found due to them being `buildInputs` anyways.

Of course, this would mean some Qt applications relying on plugins might need to be wrapped if it's not possible to set `QT_PLUGIN_PATH`/`QCoreApplication::{set,add}LibraryPaths()` during configure phase.
