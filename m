From: "nihilx7e3" <nihilx7e3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User
Date: Mon, 13 Feb 2017 22:00:52 +0000
Message-ID: <22760.c279536884@nixpkgs.nixlore.dev>
In-Reply-To: <22760@nixpkgs.nixlore.dev>
References: <22760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22760#issuecomment-279536884
X-GitHub-Login: nihilx7e3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks for replying to my issue, however, it looks like the fix & workaround you're linking refers to a guest VM using the VirtualBox opengl driver from Virtualbox Guest Additions. In that case, unless I'm really misunderstanding something, I don't think it relates to this issue.

You see, I'm not using the VirtualBox Guest Additions package at all. I am using VirtualBox on NixOS on a _host_ machine, using the nvidia drivers. Even if VirtualBox Guest Additions works fine on the guest VM, VirtualBox fails to pick up 2D/3D Acceleration from the host drivers, preventing it from working. 

Also, again, everything works fine if you execute the real VirtualBox binary from /run/current-system/bin/, bypassing the setuid-wrapper, so I'm certain it has something to do with that, though I'm not quite sure how.
