From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Darwin misc. fixes
Date: Sun, 14 Aug 2016 17:50:19 +0000
Message-ID: <17685.c239686724@nixpkgs.nixlore.dev>
In-Reply-To: <17685@nixpkgs.nixlore.dev>
References: <17685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17685#issuecomment-239686724
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking at the `jemalloc` issue. It seems that `mariadb` is looking for `malloc_stats_print` but that `libjemalloc` sticks `je_` prefix on its symbols by default (on Darwin at least) so `mariadb` fails to find the symbol. Anyone know what's up with that, and why it doesn't seem to affect linux?
