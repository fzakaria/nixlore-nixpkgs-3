From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Tue, 27 Sep 2016 20:55:41 +0000
Message-ID: <16779.c249995856@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-249995856
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that opengl driver loads wayland-1.9 from taffybars path becaues it takes precedence over the one that (should?) be embedded in mesa

`$LD_LIBRARY_PATH` has precedence over `RPATH`. I think what happens is that taffybar first loads something that loads that library from wayland-1.9 and then it starts loading libEGL which sees that the wayland lib is already loaded so doesn't attempt re-loading it (and can't anyway since it's all the same namespace by default).
