From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-installed Wine 5.0 fails to initialize OpenGL
Date: Mon, 20 Apr 2020 10:34:01 +0000
Message-ID: <85509.c616461415@nixpkgs.nixlore.dev>
In-Reply-To: <85509@nixpkgs.nixlore.dev>
References: <85509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85509#issuecomment-616461415
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some known problems with OpenGL on non-nixos (e.g. #9415)

Thanks, but there's got to be something else too. I verified by installing OpenArena. It did not function out of the box, but worked when invokedwith the `nixGLIntel` workaround suggested at the issue you mentioned. However, `nixGLIntel wine heroes4.exe` makes no difference to `wine heroes4.exe`, even after quitting WineServer and restarting it by `nixGLIntel wineserver -f` first.

So OpenGL in Nix, per se, seems to work for me. Could it be X11 issue instead?
