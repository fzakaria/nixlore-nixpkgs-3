From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: Unable to open (Drawing|Annotating)Tools XML when being run via nix-shell
Date: Sat, 04 Nov 2017 17:44:51 +0000
Message-ID: <30977.c341916072@nixpkgs.nixlore.dev>
In-Reply-To: <30977@nixpkgs.nixlore.dev>
References: <30977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30977#issuecomment-341916072
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't we construct a QT_PLUGIN_PATH of all buildInputs providing Qt plugins, similar to how it's done with PYTHONPATH, and additionally add a path containing links to "cooperating Qt plugins of the same environment" (not sure if QTDIR/plugins is scoped enough)?

Yes, we used to do it this way, but...

> In that way, discovery of non-essential plugins (no buildInputs) should still be possible using the "shared QT_PLUGIN_PATH", and essential plugins will be found due to them being buildInputs anyways.

...this actually compounds the problem. Recall, all dynamic linking takes place in a single namespace. If we have some hardcoded plugins and some runtime-detected plugins, this raises the possibility that they will want different versions of the same library (either different Nix hash, or different soversion).

I am increasingly in favor of disabling all runtime plugin detection and hardcoding everything with wrappers. It would at least turn all these inexplicable problems into simple missing-dependency problems. I may address that in the future, but at the moment I have a different Qt feature branch I am trying to merge.

> Of course, this would mean some Qt applications relying on plugins might need to be wrapped if it's not possible to set QT_PLUGIN_PATH/QCoreApplication::{set,add}LibraryPaths() during configure phase.

All Qt applications would need to be wrapped, similar to `wrapGAppsHook`.
