From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf service: init
Date: Fri, 12 Jul 2019 14:26:14 +0000
Message-ID: <62955.c510906773@nixpkgs.nixlore.dev>
In-Reply-To: <62955@nixpkgs.nixlore.dev>
References: <62955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62955#issuecomment-510906773
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, I've only read through the changes - I haven't tried it out yet, but it looks good to me! The only case not covered by this would be if one wants NetworkManager to explicitly control `/etc/resolv.conf`, but I can't really see a legitimate reason for why one would want that.

I'm seconding @jameysharp's remarks, though: in particular, removing `/etc/resolvconf.conf` doesn't really disable resolvconf. To get around this we could put either `libc=NO` or `resolvconf=NO` into `/etc/resolvconf.conf`, or we could stop updating `/etc/resolv.conf` in place by setting the `resolv_conf` variable to someplace else and symlinking `/etc/resolv.conf` to it only if resolvconf is enabled.
