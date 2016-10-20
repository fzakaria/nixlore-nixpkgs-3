From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild boot fails when xorg-server build script tries to open directories under /var/tmp
Date: Thu, 20 Oct 2016 02:58:45 +0000
Message-ID: <19673.c254996683@nixpkgs.nixlore.dev>
In-Reply-To: <19673@nixpkgs.nixlore.dev>
References: <19673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19673#issuecomment-254996683
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now this is getting odd.
1. Everything was working for the longest time.
2. `{ nix.useSandbox = true; }` all along except for
3. I started making some changes to the KDE packages, which caused massive rebuilds. I disabled `useSandbox` in the hope that I could speed up the compilation (that basically the previously compiled stuff wouldn't be thrown away every time)
4. My machine was now booted with a generation that was built with `useSandbox` disabled.

And this is where the problems started.

Checking `/etc/nix/nix.conf` it would show that useSandbox was disabled, but trying to build with (and without) `useSandbox` enabled would give the error I mentioned.

Stupid me had run `nix-collect-garbage -d` earlier as the drive was getting VERY full.

So in under to work around it, I did `mount -o remount,rw /nix/store` and edited `/etc/nix/nix.conf` to enable `useSandbox` but keep in mind that in my configuration it was still enabled all along and after a reboot `nixos-rebuild` works again.

Why would `/etc/nix/nix.conf` override? Is it because `nix-daemon` was already started without useSandbox so that takes priority?
