From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Sat, 22 Dec 2018 07:12:54 +0000
Message-ID: <24711.c449551609@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-449551609
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's somehow related to this issue. 

I have noticed that specifying both `services.xserver.videoDrivers = [ "intel" "nvidia" ];` and `hardware.bumblebee.enable = true;` results in some weird behaviour. `compton` (with "glx" backend") fails to start with `no glx extension`. `glxinfo` results in `couldn’t find RGB GLX visual or fbconfig`. But doing `primusrun glxgears -info` works just fine.

So, looks like discrete card works fine, but intel one has some trouble.

If I remove `services.xserver.videoDrivers = [ "intel" "nvidia" ];`, looks like everything works as expected, but I get `/dev/dri/card0: failed to set DRM interface version 1.4: Permission denied
` in bumblebeed logs (https://github.com/NixOS/nixpkgs/issues/20009). Not sure if it affects anything.
