From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: include libnss_sss.so
Date: Wed, 01 Jul 2015 12:08:53 +0000
Message-ID: <1868.c117636036@nixpkgs.nixlore.dev>
In-Reply-To: <1868@nixpkgs.nixlore.dev>
References: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868#issuecomment-117636036
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

That's unfortunatly not possible.
Our usage is for HPC: we are in configuration per-user and environment without root right. This can not be changed.

This is not possible to use chroot build for such usage.

My idea would have to override the default stdenv to add a "impure wrapper" that map any native nss_plugin. This is impure but quite clean, the plugin have very little change to have side effect on any other component than libc.
