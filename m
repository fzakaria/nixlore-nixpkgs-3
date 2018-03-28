From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 4.15.2018.02.09 -> 4.15.2018.03.22
Date: Wed, 28 Mar 2018 00:16:45 +0000
Message-ID: <37905.c376717107@nixpkgs.nixlore.dev>
In-Reply-To: <37905@nixpkgs.nixlore.dev>
References: <37905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37905#issuecomment-376717107
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Probably a Makefile flag would be for the best.
I'm not too good with Make though, I usually use different build systems, so honestly I have no clue what to do.
IIRC the initramfs stuff is because he's planning on mainlining this into the Linux kernel relatively soon.

Is changing
`INITRAMFS_DIR=$(PREFIX)/etc/initramfs-tools`
to
`INITRAMFS_DIR=$(DESTDIR)/etc/initramfs-tools`
what you mean?
