From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GNOME 3 and Nvidia EGLStream
Date: Tue, 26 Oct 2021 22:15:57 +0000
Message-ID: <75131.c952369179@nixpkgs.nixlore.dev>
In-Reply-To: <75131@nixpkgs.nixlore.dev>
References: <75131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-952369179
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am taking over #141768 as I've been using that setup as a daily driver and have a rough working understanding of the pieces fitting together.

And to confirm, the general problem here, that is addressed in #139354, is EGLStreams working in Wayland environment with the NVIDIA driver (aka, it doesn't now because we don't "wire up" NVIDIA's egl driver per egl-wayland's expectations). That is pretty tangential to NVIDIA having a driver that supports GBM allocation and "wiring it up" (an extra piece included in #139354), and it being discoverable (whatever I send to replace #141768).

Hope that helps.
