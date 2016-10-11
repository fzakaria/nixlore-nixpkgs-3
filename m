From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox nixos guest missing 3D acceleration
Date: Tue, 11 Oct 2016 08:39:37 +0000
Message-ID: <18457.c252848408@nixpkgs.nixlore.dev>
In-Reply-To: <18457@nixpkgs.nixlore.dev>
References: <18457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-252848408
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I have a dirty patch that makes it work. Basically, libGL.so.1 should point to VBoxOGL.so, instead of the mesa one. Then, acceleration works.

But in my machine, Optimus (Intel+NVidia), I fail to make the acceleration go through NVidia and I only get the Intel acceleration. Like this poor guy: http://superuser.com/questions/779070/use-nvidia-gpu-from-virtualbox  (but it is another topic).

We should think how to add a nixos option that makes the libGL.so.1 override in opengl-drivers/lib
