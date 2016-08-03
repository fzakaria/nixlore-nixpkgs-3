From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Wed, 03 Aug 2016 08:22:28 +0000
Message-ID: <17460.c237174391@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237174391
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz I'm almost certain that `mprotect()` hardening is not to blame, I think the logs just mislead me. I've tried disabling all PaX per-file protections (by running in non-enforcing mode) but to no avail. On a grsec enabled arch linux system, the only thing I need to do is disable `mprotect()` hardening on chromium itself (as is done in Nixpkgs). The main difference is that their chromium sandbox helper is permitted to retain the setuid bit. 

My understanding is that `--disable-setuid-sandbox` doesn't disable sandboxing entirely, but falls back on namespace-only sandboxing.

> The intention is if you want to run Chrome and only use the namespace sandbox, you can set --disable-setuid-sandbox.  But if you do so on a host without appropriate kernel support for the namespace sandbox, Chrome will loudly refuse to run.

https://bugs.chromium.org/p/chromium/issues/detail?id=598454#c11

Given that the Nixpkgs chromium can't use the setuid sandbox helper anyway, I'd think that you'd be no worse off for telling chromium to skip trying to enable it at startup. (chromium does warn you about using an unofficial command-line flag, though, but that looks like a generic warning).

Now, why trying to enable the setuid sandbox and failing appears to cause chromium to trigger a PaX violation is unclear to me.
