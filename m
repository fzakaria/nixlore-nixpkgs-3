From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Linux audit subsystem
Date: Sun, 23 Jul 2017 06:58:28 +0000
Message-ID: <11864.c317233617@nixpkgs.nixlore.dev>
In-Reply-To: <11864@nixpkgs.nixlore.dev>
References: <11864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11864#issuecomment-317233617
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The auditd.service creates an ordering cycle on basic.target/start, and therefore breaks the ordering cycle by deleting job systemd-update-utmp.service/start.
This leads to an unstable system.
https://bugs.archlinux.org/task/42633#comment129347 suggests to add DefaultDependencies=no which i will do in following merge-request.
