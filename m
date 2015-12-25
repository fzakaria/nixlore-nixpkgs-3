From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Fri, 25 Dec 2015 03:15:17 +0000
Message-ID: <11817.c167185739@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-167185739
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't use glxinfo to probe gl info from firegl. We use fglrxinfo instead. glxinfo is used in conjunction with the mesa shipped opengl library for open source drivers. firegl (catalyst or whatever) ships with it's own opengl library (and is different to the mesa implementation) hence why fglrxinfo exists.
So my point is : that glxinfo _should_ fail because it is not the right tool.
Can you try fglrxinfo and if that produces something similar too : -
`display: :0  screen: 0
OpenGL vendor string: ATI Technologies Inc.
OpenGL renderer string: AMD Radeon HD 7900 Series 
OpenGL version string: 4.5.13397 Compatibility Profile Context 15.20.1046`
Then there is no issue and your fix has worked. In that case please push for your fix to be merged asap because I think it affects issues I have with catalyst relating to a seemingly random segfault and sddm not starting.
Thanks :)
