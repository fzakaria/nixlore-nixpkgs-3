From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Tue, 03 Dec 2019 22:39:31 +0000
Message-ID: <68809.c561389781@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-561389781
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jb55 Let me first say, thank you for looking into this and making it work! It was one of the reasons I finally decided upon this GPU.

Under `nixos-19.09` if I supply `videoDrivers = [ "amdgpu" ];` it causes it to freeze (no longer even terminal access). If I supply `videoDrivers = [ "vesa" ];` it does work and reports using the `amdgpu` kernel module with `lspci -v`, but when I test the GPU performance by playing the game Factorio, it will be laggy and report a around 15fps. After rebuilding my system with `nixos-unstable` X11 failed to start with `videoDrivers = [ "vesa" ];`, but after changing it to `videoDrivers = [ "amdgpu" ];` it works perfectly and when I now play Factorio I get the same max. fps I see on Windows 10.

So, if it is supposed to work correctly under 19.09, it does not, but you can at least get the GPU somewhat functional (already an achievement considering my past experiences with other GPUs). However under unstable it works as I think you envisioned it, it at least seems to work perfectly so far.
