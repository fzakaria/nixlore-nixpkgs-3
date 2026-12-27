From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 27 Dec 2026 12:28:46 +0000
Message-ID: <594575.rc5066254766@nixpkgs.nixlore.dev>
In-Reply-To: <594575.patch.9ba2cabf6774@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.patch.9ba2cabf6774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5066254766
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227122846.gfJudXsPm7KBWIFa9kMAqI8dG_OOg3xpzbqAfxDfZQY@z>

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -690,6 +690,10 @@ in
>          serviceConfig.ExecSearchPath = lib.makeBinPath [ cfg.package.kmod ];
>        };

systemd-hibernate-resume.service must become optional based on withHibernate.
