From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting LD_LIBRARY_PATH breaks meld, ansible, possibly any Python app in Nixpkgs that use lib-dynload
Date: Mon, 10 Aug 2015 15:08:50 +0000
Message-ID: <9186.c129485204@nixpkgs.nixlore.dev>
In-Reply-To: <9186@nixpkgs.nixlore.dev>
References: <9186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9186#issuecomment-129485204
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs to be passed through. On NixOS, `LD_LIBRARY_PATH` is set to `/run/opengl-driver/lib` so that the run-time configured OpenGL implementation (like the nvidia driver) is used instead of Mesa.
