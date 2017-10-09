From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon issue with latest kernel?
Date: Mon, 09 Oct 2017 16:27:38 +0000
Message-ID: <30188.c335209556@nixpkgs.nixlore.dev>
In-Reply-To: <30188@nixpkgs.nixlore.dev>
References: <30188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30188#issuecomment-335209556
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, we can revert the amdgpu bump on master and re-apply on staging, if you think so.

I don't think Mesa or amdgpu has anything to do with it.

To summarize my testing so far,

`linux-4.9.51`: 
- `mesa-17.1.10` + `xf86-video-amdgpu-1.3.0` = working
- `mesa-17.2.2` + `xf86-video-amdgpu-1.4.0` = blank screen

`linux-4.9.53`:
- `mesa-17.1.10` + `xf86-video-amdgpu-1.3.0` = blank screen
- `mesa-17.1.10` + `xf86-video-amdgpu-1.4.0` = hard lock
- `mesa-17.2.2` + `xf86-video-amdgpu-1.3.0` = blank screen
- `mesa-17.2.2` + `xf86-video-amdgpu-1.4.0` = blank screen

Until I tested the latest `mesa` and `amdgpu`, I thought this looked like a kernel issue, particularly because I had this problem first with the 4.10 branch. But when I reverted the kernel version only, the problem persisted. I am bisecting through Nixpkgs now.
