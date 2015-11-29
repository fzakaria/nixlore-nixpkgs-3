From: "x42" <x42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Sun, 29 Nov 2015 11:27:23 +0000
Message-ID: <11079.c160404018@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-160404018
X-GitHub-Login: x42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat ,  good call.  The situation is indeed not unlike  kernel-driver <> user-space-lib (openGL, ALSA).

The "jack-server <> libjack" situation is exactly like "X-server  <> libX11,libxcb".  How is that handled on NixOS?

in case of x11/xorg the protocol (lib to server) is versioned so that different libs can communicate with a different server version, however in reality this is not always given.  (e.g Ubuntu regularly breaks this: 3rd party apps statically linked with libX11 or shipping their own libX11 fail to work).

@magnetophon: The mechanism vcunat describes is the correct one. The "uncertainty" is where to put it. `/run/opengl-driver/` is definitely not the correct location. It'll work as a quick hack (since all the infrastructure and ld-paths for that are already in place).
Even `/run/` may not be ideal, since this is a user-space/user-space communication issue and not a  kernel/use-space one. Anyway that's now down to NixOS's interpretation of the FHS.
