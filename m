From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 17:20:10 +0000
Message-ID: <9840.c139896843@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139896843
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, something doesn't add up here. You patched libGL with 

> patchelf --set-rpath /lib:/usr/lib:/lib64:/usr/lib64 ~/libgl-shim/libGL.so.1

But when you run Nix ldd on the patched libGL, it can't find libX11. Yet, your system ldd finds libX11 in /usr/lib64:

> libX11.so.6 => /usr/lib64/libX11.so.6 (0x00007f217a988000)

What happens if you run you system ldd on the patched libGL?
