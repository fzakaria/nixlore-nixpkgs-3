From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix steam on x86_64
Date: Sat, 26 Apr 2014 12:56:44 +0000
Message-ID: <2355.c41467985@nixpkgs.nixlore.dev>
In-Reply-To: <2355@nixpkgs.nixlore.dev>
References: <2355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2355#issuecomment-41467985
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just added another commit that will copy all gcc libs to /lib and /lib64.
GCCs libs have not been part of the chroot yet because they are not contained withing gcc_wrapper (the wrapper just adds a punch of wrapper scripts to /bin).
Games within Steam do start without this alteration because Steam ships its own set of gcc libraries.
However with this patch it is now possible to start any binary within the chrooted environment without any problems, they just work like on any other linux system :)
This is needed for stuff like server binaries shipped via Steam or for starting games/programes downloaded somewhere else within the chroot.

Also note that this patches buildFHSChrootEnv so any pkgs using it will profit of it.

The only probably unwanted thing with it is that i have added a global gcc_multi variable. Till now there just is a gcc variable pointing to the current default gcc version (gcc48). There was nothing like that for gcc_multi and all pkgs utilizing it had to choose the right gcc_multi version by themselves. This makes updating the default gcc version hard because every package using gcc_multi would have to be updated too or you would get a system with many different gcc versions...
This variable currently points to gcc48_multi and is defined along with the gcc variable.
