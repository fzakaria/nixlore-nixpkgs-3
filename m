From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Mon, 03 May 2021 06:18:14 +0000
Message-ID: <17162.c831047048@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-831047048
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akamaus 

> Unfortunately, it fails on SDL initialization, but I guess its a separate issue. I remember getting similar error when I was experimenting with running on Nixos UE4 built in ubuntu docker. Unfortunately, forgot how to tackle it.

I saw the same error when the X11 libraries were missing. The shell script `bin/UE4Editor` is responsible for setting `LD_LIBRARY_PATH` to ensure such runtime dependencies can be found.

(There are also runtime dependencies on libGL and libvulkan, required by the splash screen and the engine renderer, respectively.)
