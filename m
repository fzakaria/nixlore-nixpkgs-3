From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Tue, 02 Aug 2016 23:59:37 +0000
Message-ID: <17460.c237087934@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237087934
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding this issue, it's been raised before but not recorded (as far as I can tell). You should also see a message like

> grsec: denied RWX mmap of <anonymous mapping>  /nix/store/6xhfxlrnjwq8f54qpmzp9c0jjpxya8b0-chromium-51.0.2704.103/libexec/chromium/chromium[chromium:5077]

The "normal" fix for this is to disable `mprotect()` restrictions, however that's already done (per `paxctl -v`). For some reason, chromium does work if you set the flag via xattrs. I'm stumped ... EDIT: this was only because I tested on Arch Linux where ELF PaX markings aren't even supported ...)
