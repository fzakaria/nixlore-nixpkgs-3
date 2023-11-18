From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Sat, 18 Nov 2023 23:56:44 +0000
Message-ID: <30336.c1817681122@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-1817681122
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have an initial attempt at https://github.com/io12/nix-snapd. So far it works with most of the snaps I've been using for testing.

I think it's now in a state where it works really well. Lots of people in this thread mentioned wanting snap support because microk8s requires it, but microk8s seems like a very complicated snap that deploys multiple systemd services, expects FHS, but also expects the FHS to contain more entries in /etc than buildFHSEnvChroot creates, and also apparently expects /usr to be writable. It might be possible to improve buildFHSEnvChroot or create an ad-hoc version just for snap, and mount an overlayfs over /usr so that it's writable, but even after this there might be other compatibility issues. I think that if people need microk8s it should probably be packaged directly for NixOS so that it can have source patches to fix compatibility issues. Most other snaps work fine, though.
