From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix virt-manager on non-gnome systems
Date: Thu, 11 Jul 2019 13:52:09 +0000
Message-ID: <64627.c510494789@nixpkgs.nixlore.dev>
In-Reply-To: <64627@nixpkgs.nixlore.dev>
References: <64627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64627#issuecomment-510494789
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When SpiceGtkClient is loaded via GI it also needs GStreamer and cannot find it because needed paths are not in GI_TYPELIB_PATH. I was able to see the cause only after patching virtManager/details/viewer.py to show all exceptions.

I think we're preferring, in this case, to make the typelibs available within it by hardcoding them with
a patch to the source code.
