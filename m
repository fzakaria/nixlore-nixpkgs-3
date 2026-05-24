From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Handle lvm cached volumes properly
Date: Sun, 24 May 2026 15:23:51 +0000
Message-ID: <15516.c4529148067@nixpkgs.nixlore.dev>
In-Reply-To: <15516@nixpkgs.nixlore.dev>
References: <15516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15516#issuecomment-4529148067
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cache_check` should be available and configured in the initrd, if you set `services.lvm.boot.thin.enable` and `boot.initrd.services.lvm.enable`.
For the regular system, `services.lvm.boot.thin.enable` should be enough.

See here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/lvm.nix#L163
