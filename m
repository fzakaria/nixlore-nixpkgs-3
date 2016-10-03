From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: replace XKB_BINDIR with compile time option
Date: Mon, 03 Oct 2016 15:17:33 +0000
Message-ID: <19196.c251134983@nixpkgs.nixlore.dev>
In-Reply-To: <19196@nixpkgs.nixlore.dev>
References: <19196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19196#issuecomment-251134983
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's certainly possible `XORG_DRI_DRIVER_PATH` no longer does anything.

I do think `LD_LIBRARY_PATH` is necessary for the proprietary NVIDIA driver and other non-Mesa drivers. A more general solution would be to generate a wrapper script for the X server that sets the required environment variables.
