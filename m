From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Wed, 06 Jan 2016 17:01:43 +0000
Message-ID: <11740.c169388489@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-169388489
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand what's not clear about libglx

I don't have the background/understanding of how any given app (including `glxinfo`) interacts with the graphics drivers. I'll try to again re-state my current understanding and my outstanding questions.

I have gathered that libglx is a part of the graphics driver "suite", there there are conflicting versions of it, and that it's up to NixOS to resolve that conflict.

I'm not sure if libglx is special, but it seems to me that for any app that needs any library belonging to the graphics driver, Nix should make the appropriate connection. Note that it's not clear to me precisely by what means this "connection" should be made, whether it takes the form of LD_LIBRARY_PATH, patchelf, or something else.

The specific case in question for this issue, which has not been answered in a way that I can understand, is why the app `glxinfo` does not use the unfree ATI driver (fglrx) when it is installed. If libglx is a relevant library to glxinfo that is a part of the fglrx driver, and NixOS is responsible for the "switching", what needs to happen to set things right? And also important to me: can it be solved in a way that also ensures other applications do not have this problem?
