From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opengl: enable S3TC by default
Date: Sun, 15 Mar 2020 04:24:45 +0000
Message-ID: <82630.c599166286@nixpkgs.nixlore.dev>
In-Reply-To: <82630@nixpkgs.nixlore.dev>
References: <82630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82630#issuecomment-599166286
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More digging: it seems like the only reason for libtxc_dxtn being useful was some wine-staging patch that could use it sometimes, and that patch was also picked up by Lutris.

This matches the build-time dependencies in nixpkgs. There could be other run-time dependencies, but I would expect the runtime path thing was also for wine-staging. Looking at [the wine-staging docs from 2017](https://wiki.winehq.org/Wine-Staging_Packaging):

> Since 1.7.37 it is not necessary anymore to have this library available at build time, if it is called either `libtxc_dxtn.so` or `libtxc_dxtn_s2tc.so.0`. If your distro uses a library with a different name, you still need it. This change was done to simplify building Wine Staging on distros where libtxc_dxtn is not available in the official repositories.

However, wine-staging stopped using libtxc_dxtn around 2018: https://github.com/wine-staging/wine-staging/pull/56

Gentoo went through the same deprecation process, though they had to keep the package for compatibility with old overlays: https://bugs.gentoo.org/654466

Let's just kill the package and all uses of it?
