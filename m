From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xserver memory leak
Date: Sun, 09 Jul 2017 07:56:41 +0000
Message-ID: <26567.c313905254@nixpkgs.nixlore.dev>
In-Reply-To: <26567@nixpkgs.nixlore.dev>
References: <26567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26567#issuecomment-313905254
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok In `top` you should be able to figure out the set of processes with high memory. There are cases where the X server has no leak, but the clients create a leak due to bad usage of the X server. 

https://bugs.launchpad.net/ubuntu/+source/xserver-xorg-video-intel/+bug/1272338 is a case of a video driver bug.

For all the user space memory applications, you can use [valgrind](http://valgrind.org).

For possible driver issues, you can do https://unix.stackexchange.com/questions/209284/kernel-memory-leak-detection.
