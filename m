From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Tests: record an flv of the test
Date: Tue, 02 Jan 2018 02:18:12 +0000
Message-ID: <33299.c354694127@nixpkgs.nixlore.dev>
In-Reply-To: <33299@nixpkgs.nixlore.dev>
References: <33299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33299#issuecomment-354694127
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc: Using VNC looks like a bit of a workaround to me, because first of all the machine states will get further away from real machines, it also doesn't capture bootup and/or anything else that doesn't involve an X server and the video stream also will come with an overhead because it travels through the guest's user space.

Maybe it's a better idea to create a patch for `qemu` itself, like for example [this one](https://lists.gnu.org/archive/html/qemu-devel/2017-05/msg00865.html)?

Regardless of that, using SPICE instead of VNC IMHO is a better option (if you don't want to patch qemu) because it doesn't have the overhead mentioned above, it's supported by QEMU using the QXL video device and also doesn't involve additional options in the `virtualisation` module as we can simply use a UNIX socket instead of assigning a TCP port.
