From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Tue, 05 Jan 2016 22:21:20 +0000
Message-ID: <11740.c169152205@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-169152205
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why any application, glxinfo or not, would need to be patched based on what driver is installed?

Purity in Nixos. When glxinfo is built it cannot see ati-drivers and does not know that ati-drivers are installed (should it need to.)
In your debug you can see glxinfo is looking for /usr/X11R6/lib64/modules/dri/fglrx_dri.so and that path is clearly wrong. The root of that problem lies either with glxinfo or the opengl library.

> But how would we know that glxinfo is the only app not seeing the correct library paths?

You can test, use ldd to check paths and run strace on programs.

> I have at least one other app not working correctly when I use unfree Catalyst, so I'm concerned this is a systemic problem.

Which app is not working? You have one other app not working or you have more than one not working? Maybe this is a systemic problem. It wouldn't be a reason to be concerned.

> Shouldn't every app, including glxinfo, be using whatever is in /run/opengl-driver as the driver?

I don't understand. Graphical applications talk to the xserver, usually using a toolkit library and the xserver handles the driver.
