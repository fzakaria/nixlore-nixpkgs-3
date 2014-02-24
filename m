From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-3.4 fails on NixOps deployed Hetzner machine
Date: Mon, 24 Feb 2014 21:16:18 +0000
Message-ID: <1830.c35939058@nixpkgs.nixlore.dev>
In-Reply-To: <1830@nixpkgs.nixlore.dev>
References: <1830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1830#issuecomment-35939058
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will also mention this box is running a fairly hardened grsecurity kernel (`uname -a` = `Linux snake 3.13.4-grsec #1-NixOS...`) with extra options like denying chroot breakouts, but I imagine this probably isn't relevant for Clang here since I don't see anything in my logs, and the error more points to a legitimate bug (perhaps in the search path) as opposed to the kernel denying privileges (which would probably result in a syscall error).
