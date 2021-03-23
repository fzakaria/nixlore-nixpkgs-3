From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Tue, 23 Mar 2021 03:18:11 +0000
Message-ID: <73095.c804559423@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-804559423
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a separate issue it seems. The canonical way of solving this is by using the `modprobe@.service` to ensure a given module is loaded and then have a dependency on `modprobe@drm.service` from sddm/gdm. However, we are not installing that unit *and* it needs to be patched as the path to `modprobe` is in `/sbin`. Do you mind trying with a dummy module that does that and then introduce a dependency on that instead?
