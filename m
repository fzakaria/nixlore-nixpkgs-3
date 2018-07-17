From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Never stop system.slice
Date: Tue, 17 Jul 2018 17:36:04 +0000
Message-ID: <43682.c405664635@nixpkgs.nixlore.dev>
In-Reply-To: <43682@nixpkgs.nixlore.dev>
References: <43682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43682#issuecomment-405664635
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @edolstra @ocharles (since you've contributed the most to switch-to-configuration.pl)

Is this change ok? I've tried to keep it as minimal as possible to avoid further bugs.

Running `nixos-rebuild dry-activate 2>&1 | grep system.slice` with and without this commit (after switching from `18.03` to `nixos-unstable`) should already be enough to verify it.

Edit: I've initially set the wrong branch, this should go into master (and 18.09), but we should probably also backport it to 18.03 in case we upgrade the systemd version.
