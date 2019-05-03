From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc9: init at 9.1.0 (released today)
Date: Fri, 03 May 2019 10:57:47 +0000
Message-ID: <60860.c489058730@nixpkgs.nixlore.dev>
In-Reply-To: <60860@nixpkgs.nixlore.dev>
References: <60860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60860#issuecomment-489058730
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closure size changes wrt. current `gcc8`:
 - `.lib`: libstdc++ grew by almost half a megabyte (quite significant, but I can't see anything wrong)
 - `.out`: increases in various places &ndash; static libstdc++, includes, binaries, ... +7 MiB of disk usage total
 - no changes in retained dependencies
