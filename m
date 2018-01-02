From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Tests: record an flv of the test
Date: Tue, 02 Jan 2018 02:47:40 +0000
Message-ID: <33299.c354695784@nixpkgs.nixlore.dev>
In-Reply-To: <33299@nixpkgs.nixlore.dev>
References: <33299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33299#issuecomment-354695784
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it also doesn't capture bootup and/or anything else that doesn't involve an X server

This does capture boot up, and is implemented in and by qemu as a way of viewing the video output of the guest from the host. It isn't passing the VNC connection to the guest. For this reason, I think it isn't so much of a workaround and doesn't change the guest configuration in any appreciable way.

I would have liked to use a unix socket, but couldn't find a VNC recorder which supported it.

QXL would be fine, but I'm not sure it actually provides any benefits (other than unix socket support) over this patch. Am I mistaken?

Here is an example video: gsc.io/machine-0.flv
