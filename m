From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsec, CAP_SYS_ADMIN, and systemd-nspawn (systemd-231)
Date: Sun, 14 Aug 2016 17:33:39 +0000
Message-ID: <17714.c239685911@nixpkgs.nixlore.dev>
In-Reply-To: <17714@nixpkgs.nixlore.dev>
References: <17714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17714#issuecomment-239685911
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `boot.kernel.sysctl."kernel.grsecurity.chroot_caps" = 0`. This is currently not set when containers are enabled, so maybe I should add it. Though it is a bit unfortunate that we seem to have to disable all chroot restrictions in order for things to work ... I guess we really need to get role based access control going.
