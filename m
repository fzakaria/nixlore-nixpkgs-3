From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Thu, 23 Apr 2020 21:42:22 +0000
Message-ID: <84117.c618687307@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-618687307
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After looking into using more libraries from nixpkgs, i found we can use `lz4`, `zstd`, `libopus`, `openssl`, and `libzip`. (Note that `fmt` won't work until #84771 is merged, yuzu requires version 6.2.0 or higher.)

When I first tried to package Yuzu I looked into if it was possible to build without git submodules, I added buildInputs for each package that had an error in the log. Some of them weren't being detected properly, and I had other issues. So I just decided to use submodules.

I think what you're suggesting is sort of a hybrid approach, where we use both submodules and supply system libraries. I avoided this to keep things simple, but maybe there's some advantages to doing it this way.

> I'll wait till...

Let's keep this great momentum going and get this merged, nothing is a buzzkill like waiting for upstream changes :P

And our current git rev is working fine.
