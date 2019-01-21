From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Darwin GSettings support
Date: Mon, 21 Jan 2019 16:01:32 +0000
Message-ID: <54007.c456122303@nixpkgs.nixlore.dev>
In-Reply-To: <54007@nixpkgs.nixlore.dev>
References: <54007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54007#issuecomment-456122303
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke glibmm on darwin: https://hydra.nixos.org/build/87684380

Complains about not finding a header file:
> desktopappinfo.cc:27:10: fatal error: 'gio/gdesktopappinfo.h' file not found
#include <gio/gdesktopappinfo.h>
         ^~~~~~~~~~~~~~~~~~~~~~~
1 error generated.

There's similar failures in other darwin derivations.

Needed by inkscape: https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents
