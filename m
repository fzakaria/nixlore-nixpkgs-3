From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add option to run qemu as non-root
Date: Fri, 10 Aug 2018 06:55:06 +0000
Message-ID: <37281.c411993131@nixpkgs.nixlore.dev>
In-Reply-To: <37281@nixpkgs.nixlore.dev>
References: <37281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37281#issuecomment-411993131
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `qemu` doesn't run as a systemd service. It is forked by `libvirtd` when a guest is started. Also, some persistent files (disk image, nvram, save files,...) will be owned by the user `qemu` runs as, so it must be static.
