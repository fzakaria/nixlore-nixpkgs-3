From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers: private networking broken with linux 4.14 and systemd 238
Date: Mon, 02 Apr 2018 18:04:46 +0000
Message-ID: <38341.c377996176@nixpkgs.nixlore.dev>
In-Reply-To: <38341@nixpkgs.nixlore.dev>
References: <38341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38341#issuecomment-377996176
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I observed is that we compile systemd (and glibc etc. ) with the latest linux-headers (currently 4.15), no matter what kernel version actually runs on the system.  This may not work according to [kernel doc](https://www.kernel.org/doc/Documentation/kbuild/headers_install.txt) : 

> Kernel headers are backwards compatible, but not forwards compatible.  This
means that a program built against a C library using older kernel headers
should run on a newer kernel (although it may not have access to new
features), _but a program built against newer kernel headers may not work on an
older kernel_.

Don't know if that is relevant for this issue but will do a little experiment.
