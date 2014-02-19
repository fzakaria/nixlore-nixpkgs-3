From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checksec: version 1.5
Date: Wed, 19 Feb 2014 22:01:35 +0000
Message-ID: <1790.c35554740@nixpkgs.nixlore.dev>
In-Reply-To: <1790@nixpkgs.nixlore.dev>
References: <1790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1790#issuecomment-35554740
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I've made a few more changes. These make checksec 100% compatible. One of them was just to fix the libc check.

For the second, it's `checksec --kernel` support. In order to do this, I had to export the `linux-config` package from `kernel` (`kernel.configfile`), and refactor `checksec` to be a kernel-based package. It now specifies the kernel configuration file to check inside the executable, which works fine.

Thanks to @vcunat for the help.
