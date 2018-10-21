From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: Introduce several tweaks to systemd-nspawn from upstream systemd
Date: Sun, 21 Oct 2018 15:51:02 +0000
Message-ID: <48771.c431680024@nixpkgs.nixlore.dev>
In-Reply-To: <48771@nixpkgs.nixlore.dev>
References: <48771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48771#issuecomment-431680024
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fixed now.   Apparently `machines.target` isn't activated because there is no dependency from `multi-user.target` on `machines.target` However, I still don't get why  the `systemd` package does not include `multi-user.target.wants/machines.target` as according to the `meson.build` file, that file should be included in the systemd build artifacts.  Can someone with knowledge of the `systemd` packaging story have a look at this? Specifically at the issue described in this commit: https://github.com/NixOS/nixpkgs/pull/48771/commits/b047c514b07c9ee34fe4ee323328763af0378dd9
