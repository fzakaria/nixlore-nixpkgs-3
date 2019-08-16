From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Virtual machines fail to start.
Date: Fri, 16 Aug 2019 17:08:14 +0000
Message-ID: <65564.c522082121@nixpkgs.nixlore.dev>
In-Reply-To: <65564@nixpkgs.nixlore.dev>
References: <65564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65564#issuecomment-522082121
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case this helps somebody:

I added https://github.com/NixOS/nixpkgs/pull/66725. After using `wrapQtAppsHook` to wrap every executable (and only those, not the `.so` files present in `$out/libexec`), I tried to run the virtualbox tests again (with hardening disabled), see https://github.com/flokli/nixpkgs/commits/wrapqtappshook-virtualbox .

The tests seem to not crash immediately anymore, but the virtual machines still didn't boot up. I did not yet start a machine interactively to investigate.
