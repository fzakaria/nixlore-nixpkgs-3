From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Mon, 27 Aug 2018 00:43:42 +0000
Message-ID: <39329.c416085578@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416085578
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I see what happened here: on the ofborg builder the relevant interface has the name `ens8`. On my machine (and in the tests) it's `ens4`. With initrd networking you need to give `udhcpc` the interface name as an argument (unless it's the default `eth0`), so this failed to configure the interface. 

This is strange. I would have thought that our qemu test setup would give VMs the same emulated hardware on every host, so interfaces should always have the same predictable names. Apparently not.

Don't really know how to fix this. If we cannot rely on qemu giving a reproducible environment on each build host, we're fundamentally screwed...
