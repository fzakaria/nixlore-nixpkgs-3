From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Thu, 23 May 2019 21:15:50 +0000
Message-ID: <9415.c495387841@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-495387841
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schell You might have a look at [nix-bundle](https://github.com/matthewbauer/nix-bundle) (nix -> AppImage), but it's not a complete solution for applications that need hardware rendering through a system libGL (links to this issue). You could use software rendering for libGL, but that might not be fast enough, I don't know. Otherwise the solutions above I believe are for nix users.

@guibou @vcunat  IIUC, nixGL will force applications to depend on specific graphics drivers and libGL libraries (that happen to match system requirements), which probably depend on their own version of libc. The application might be packaged with a very specific version of libc. Which one wins? The libc needed by the graphics driver? If so, is that safe (application developers aren't expecting a change)? Or perhaps it is unwise for graphics applications to pin to a specific version of libc in the first place (nix seems to promote pinning), given expected libGL system variation for desktop apps?
