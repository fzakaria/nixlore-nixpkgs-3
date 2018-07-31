From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't work
Date: Tue, 31 Jul 2018 07:40:21 +0000
Message-ID: <19154.c409126385@nixpkgs.nixlore.dev>
In-Reply-To: <19154@nixpkgs.nixlore.dev>
References: <19154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19154#issuecomment-409126385
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm suffering from the same problem (using NixOS 18.03). I discovered that k3b used to use cdrkit instead of cdrtools ( https://github.com/NixOS/nixpkgs/issues/6002 ), but it was -- possibly inadvertently -- changed with this commit: https://github.com/NixOS/nixpkgs/commit/e690c3a8dd566651f5fa237bb6cb1d3166450b50 .  I replaced cdrtools with cdrkit in the k3b wrapper script by hand, which fixed the problem on my machine.

Maybe it suffices to replace cdrtools with cdrkit in the k3b build recipe to fix this?

By the way, I also played around with the cdrom group, but it's apparently not needed: Users seem to gain r/w-access to optical drives simply by logging in.
