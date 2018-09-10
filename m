From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: don't use jemalloc w/musl
Date: Mon, 10 Sep 2018 14:46:17 +0000
Message-ID: <46450.c419939723@nixpkgs.nixlore.dev>
In-Reply-To: <46450@nixpkgs.nixlore.dev>
References: <46450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46450#issuecomment-419939723
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had used musl with jemalloc 3.6.0.

`sys/sysctl.h` seems to be a BSD header, it does not exist on Linux even with Glibc.

Edit: it does exist and is documented [here](https://ftp.gnu.org/old-gnu/Manuals/glibc-2.2.3/html_chapter/libc_30.html), my `locate` has somehow missed it.
