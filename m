From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Sat, 24 Sep 2016 17:35:21 +0000
Message-ID: <16779.c249377253@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-249377253
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, right, I confirm that if the NixOS uses `mesa_drivers` built against `wayland-1.9.0`, this problem goes away both for programs built against old _and_ new wayland. I think such a setup might instead break use cases that rely on new libwayland* features, but I suppose that should be a minority, so we might risk that (but it's almost untested ATM).
