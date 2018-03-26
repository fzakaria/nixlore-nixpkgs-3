From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User
Date: Mon, 26 Mar 2018 17:40:06 +0000
Message-ID: <22760.c376250141@nixpkgs.nixlore.dev>
In-Reply-To: <22760@nixpkgs.nixlore.dev>
References: <22760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22760#issuecomment-376250141
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this issue on unstable (56fb68dcef494b7cdb3e09362d67836b8137019c).

I have the following in my config:

```
  virtualisation.virtualbox.host.enable = true;
  virtualization.virtualbox.host.enableHardening = false;
  users.extraUsers.jb55.extraGroups = [ "vboxusers" ];
```

Running `LIBGL_DEBUG=verbose VirtualBox` I get:

```
libGL: screen 0 does not appear to be DRI2 capable
libGL: OpenDriver: trying /run/opengl-driver/lib/dri/tls/swrast_dri.so
VirtualBox: supR3HardenedVerifyFileFollowSymlinks: Failed to resolve the real path '/run/opengl-driver/lib/dri/tls/swrast_dri.so': No such file or directory (2)
libGL: OpenDriver: trying /run/opengl-driver/lib/dri/swrast_dri.so
VirtualBox: supR3HardenedVerifyFileFollowSymlinks: Failed to resolve the real path '/run/opengl-driver/lib/dri/swrast_dri.so': No such file or directory (2)
libGL: dlopen /run/opengl-driver/lib/dri/swrast_dri.so failed ((null))
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
```

and when attempting to enable hardware acceleration I see:

![mar26-102913](https://user-images.githubusercontent.com/45598/37922603-d245f6d6-30e1-11e8-906e-08123fd7eb9c.png)
