From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building open-vm-tools fails with error: Deprecated pre-processor symbol [-Werror]
Date: Fri, 18 Oct 2019 22:12:35 +0000
Message-ID: <71311.c543975723@nixpkgs.nixlore.dev>
In-Reply-To: <71311@nixpkgs.nixlore.dev>
References: <71311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71311#issuecomment-543975723
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're using a deprecated function in glib
* https://developer.gnome.org/glib/unstable/glib-Deprecated-Thread-APIs.html#g-static-mutex-lock

It needs a patch to rewrite to use
* https://developer.gnome.org/glib/unstable/glib-Threads.html#g-mutex-lock
