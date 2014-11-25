From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Tue, 25 Nov 2014 10:52:08 +0000
Message-ID: <5051.c64382436@nixpkgs.nixlore.dev>
In-Reply-To: <5051@nixpkgs.nixlore.dev>
References: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-64382436
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I launch an application like totem 3.14:

```
pci id for fd 10: 80ee:beef, driver (null)
libGL error: dlopen /run/opengl-driver/lib/dri/vboxvideo_dri.so failed (/run/opengl-driver/lib/dri/vboxvideo_dri.so: cannot open shared object file: No such file or directory)
libGL error: unable to load driver: vboxvideo_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: vboxvideo
```

Never saw this thing in vbox. The vboxvideo_dri.so has always been there under the vbox derivation. So it must have been some mesa/xorg upgrade or a regression in the nixos video drivers module.
