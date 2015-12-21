From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Mon, 21 Dec 2015 20:25:50 +0000
Message-ID: <11817.c166408630@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-166408630
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do all the missing files while running glxinfo mean that glxinfo needs its LD_LIBRARY_PATH modified? Somehow that doesn't seem right.

No. Each library is searched on a list of directories. It's normal that most of these are misses. Typically it is found in the end on one of the paths, even in your log.
