From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt is too old for qemu in unstable
Date: Wed, 26 Feb 2020 10:53:48 +0000
Message-ID: <81102.c591365249@nixpkgs.nixlore.dev>
In-Reply-To: <81102@nixpkgs.nixlore.dev>
References: <81102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81102#issuecomment-591365249
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out Nix was adding `--disable-dependency-tracking` flag which caused weird build failures.

After adding `dontAddDisableDepTrack = true` and some other small tweaks, it builds.

I'll try to open a PR myself this week after I test it. I won't be able to test it on Darwin, though.

([apparently](https://bugzilla.redhat.com/show_bug.cgi?id=1783626) autotools will be replaced with meson soon in libvirt)
