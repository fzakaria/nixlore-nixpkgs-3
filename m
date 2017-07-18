From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd: fails to launch containers
Date: Tue, 18 Jul 2017 19:31:31 +0000
Message-ID: <25280.c316172360@nixpkgs.nixlore.dev>
In-Reply-To: <25280@nixpkgs.nixlore.dev>
References: <25280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25280#issuecomment-316172360
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved this a while ago with:

1. `sudo mkdir -p /var/lib/lxc/rootfs`
2. enable apparmor in configuration.nix (https://github.com/raphael/linux-samus/issues/103)

I'm not 100% sure if both of these are required or are still relevant, so please keep that in mind.

EDIT: These instructions are misleading/inaccurate. Please refer to https://github.com/NixOS/nixpkgs/issues/25280#issuecomment-364625022.
