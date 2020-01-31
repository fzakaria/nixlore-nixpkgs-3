From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-wrapper: rename gdkWayland->forceWayland; always use libglvnd
Date: Fri, 31 Jan 2020 03:17:40 +0000
Message-ID: <73365.c580563682@nixpkgs.nixlore.dev>
In-Reply-To: <73365@nixpkgs.nixlore.dev>
References: <73365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73365#issuecomment-580563682
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange. I disabled Iris and restarted Sway and starting Firefox from a terminal still absolutely fills my console with "Failed to load EGL library 3!" etc, and the same error specifically on webgl.org:
```
Attempting load of libEGL.so
JavaScript warning: https://get.webgl.org/, line 193: Error: WebGL warning: <SetDimensions>: Failed to create WebGL context: WebGL creation failed: 
* tryNativeGL
* Exhausted GL driver options.
JavaScript warning: https://get.webgl.org/, line 197: Error: WebGL warning: <SetDimensions>: Failed to create WebGL context: WebGL creation failed: 
* tryNativeGL
* Exhausted GL driver options.
```
To be clear:
```
$ env | grep MESA_

[nothing]
```
