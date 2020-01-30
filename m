From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-wrapper: rename gdkWayland->forceWayland; always use libglvnd
Date: Thu, 30 Jan 2020 08:28:47 +0000
Message-ID: <73365.c580139239@nixpkgs.nixlore.dev>
In-Reply-To: <73365@nixpkgs.nixlore.dev>
References: <73365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73365#issuecomment-580139239
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been a couple of months and I can confirm that this commit is still required to get WebGL (https://get.webgl.org) working with Firefox stable on `nixos-unstable` with Intel/iris graphics.

Or if there's a better way to solve this, I can update the PR?

Thanks!

EDIT: This is the output without `libglvnd` available to Firefox:
```
firefox -p stable

(firefox:15212): dbind-WARNING **: 00:26:31.077: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Attempting load of libEGL.so
JavaScript warning: https://get.webgl.org/, line 193: Error: WebGL warning: <SetDimensions>: Failed to create WebGL context: WebGL creation failed: 
* tryNativeGL
* Exhausted GL driver options.
JavaScript warning: https://get.webgl.org/, line 197: Error: WebGL warning: <SetDimensions>: Failed to create WebGL context: WebGL creation failed: 
* tryNativeGL
* Exhausted GL driver options.
```
