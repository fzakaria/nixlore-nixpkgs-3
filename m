From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Mon, 23 Sep 2019 19:27:42 +0000
Message-ID: <66601.c534248001@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-534248001
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu I've found a root cause. If you look at strace, it can't find libdrm.so.2 library. Pointing to it makes the above commands work:
`env __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia LD_LIBRARY_PATH=/nix/store/jlmgzgil9lqm2bwv6kfbizr2ijbhy6zg-libdrm-2.4.99/lib glxgears`
`env __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia LD_LIBRARY_PATH=/nix/store/jlmgzgil9lqm2bwv6kfbizr2ijbhy6zg-libdrm-2.4.99/lib glmark2`
Do you know how to fix it properly?
