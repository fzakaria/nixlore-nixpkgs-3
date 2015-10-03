From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-chrootenv: add /etc/os-release from host
Date: Sat, 03 Oct 2015 19:28:41 +0000
Message-ID: <10205.c145280875@nixpkgs.nixlore.dev>
In-Reply-To: <10205@nixpkgs.nixlore.dev>
References: <10205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10205#issuecomment-145280875
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can somewhat agree to that.

But on the other hand, it is sort of a similar thing that happens when running an application built with nix on Ubuntu; the application will see /etc/os-release being Ubuntu, but the application will not use any Ubuntu libraries...

If we fake /etc/os-release (say, put NAME=nixpkgs-fhs-chroot), doesn't that just compilcate things? I mean, /etc/os-release cannot fully capture the "closure" or "identity" of the chroot, so why bother trying?

I guess it boils down to, what kind of lie we want to tell :-)
