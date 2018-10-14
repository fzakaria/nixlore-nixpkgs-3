From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User
Date: Sun, 14 Oct 2018 07:06:14 +0000
Message-ID: <22760.c429602072@nixpkgs.nixlore.dev>
In-Reply-To: <22760@nixpkgs.nixlore.dev>
References: <22760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22760#issuecomment-429602072
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same problem since the update to NixOS 18.09. However, I'm not using Nvidia, but (as of `hwinfo`):
> Intel Xeon E3-1200 v3/4th Gen Core Processor Integrated Graphics Controller

The `glxgears` are rotating smoothly. As stated in the original report, even `VBoxTestOGL --test 3D --log /dev/stdout` gives me
> Testing 3D Succeeded!

The command `LIBGL_DEBUG=verbose VirtualBox` didn't show any relevant output besides Qt complaining about "No XVisualInfo for format QSurfaceFormat".

This worked find for me in NixOS 18.03. While the sympoms are very similar I'm therefore not sure if my problem is the same that was reported here originally. So I can open a new issue if requested.
