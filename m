From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.cmake: compile with _FILE_OFFSET_BITS=64 for 32-bit targets
Date: Mon, 09 May 2022 17:16:23 +0000
Message-ID: <87704.c1121365482@nixpkgs.nixlore.dev>
In-Reply-To: <87704@nixpkgs.nixlore.dev>
References: <87704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87704#issuecomment-1121365482
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a testcase not related to `cmake`: try to run `loadkeys -m -u us` in 32 bit qemu, it will fail to find any file in `/etc/kbd/keymaps`

So, in all 32 bit qemu guests, `systemd-vconsole-setup.service` does fail
