From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.2.0 -> 1.3.0
Date: Mon, 27 Feb 2017 05:50:59 +0000
Message-ID: <23215.c282634119@nixpkgs.nixlore.dev>
In-Reply-To: <23215@nixpkgs.nixlore.dev>
References: <23215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23215#issuecomment-282634119
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan strace can also report the stack trace with the `-k` parameter, this can help you finding the right location. If you are familiar with gdb, then you could find the pointer, which is used for the write to `resolv.conf` and use a [watchpoint](https://sourceware.org/gdb/onlinedocs/gdb/Set-Watchpoints.html) to check if either the pointer gets overwritten or the target memory. You probably also want to recompile openfortivpn with debug flags `openfortivpn.overrideDerivation (old: { dontStrip = true; }))`
