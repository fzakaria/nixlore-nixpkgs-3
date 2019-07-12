From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix virt-manager on non-gnome systems
Date: Fri, 12 Jul 2019 21:07:00 +0000
Message-ID: <64627.c511033582@nixpkgs.nixlore.dev>
In-Reply-To: <64627@nixpkgs.nixlore.dev>
References: <64627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64627#issuecomment-511033582
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR is ready for now.

I've added a custom `buildPhase` so there's no need for mass-rebuild right now (if/when the change for `setupPyDistFlags` is accepted we can remove the phase).

Also added  `gst-plugins-good` to the `spice-gtk`'s `propagatedBuildInputs` as I found out while testing `virt-viewer` (thanks to @offlinehacker for directing attention there) sound was not working in either virtmanager or virtviewer without "good" plugins.

Funnily enough while testing I forgot to add `gtk3` back to `buildInputs` but it seems everything works fine without it.
