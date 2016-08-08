From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building util-linux-2.28 on a grsecurity kernel fails at chmod
Date: Mon, 08 Aug 2016 19:09:56 +0000
Message-ID: <17501.c238344255@nixpkgs.nixlore.dev>
In-Reply-To: <17501@nixpkgs.nixlore.dev>
References: <17501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17501#issuecomment-238344255
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrobbetts I'm assuming you're doing sandboxed builds? You could try setting `boot.kernel.sysctl."kernel.grsecurity.chroot_deny_chmod"`, it controls whether a chrooted process is permitted to do `chmod +s`. I'll look into adding that to the module, but I'm going to be semi afk for a while.
