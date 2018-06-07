From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to depend on SDL2 (libGL error)
Date: Thu, 07 Jun 2018 09:03:18 +0000
Message-ID: <41620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41620
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I hope opening an issue for this is appropriate. I'm using pysdl2 (meaning I have `pysdl2` in my `propagatedBuildInputs`), which depends on SDL2, of course. Initialization of SDL2 fails because it cannot find `libGL.so.1`. 
Looking at SDL2's source code, I see that it tries to `dlopen` either "libGL.so.1" (hard-coded) or whatever is inside `SDL_OPENGL_LIBRARY`. To properly package my application, am I to create a wrapper script for my application that sets this environment variable? Or what's the recommended approach when depending on libGL? I'm aware of PR 37369 (glvnd), but I'm not sure how to react to it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41620
