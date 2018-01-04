From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.nvidia-x11 fails to compile for kernel 4.9.74
Date: Thu, 04 Jan 2018 02:57:06 +0000
Message-ID: <33410.c355187071@nixpkgs.nixlore.dev>
In-Reply-To: <33410@nixpkgs.nixlore.dev>
References: <33410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33410#issuecomment-355187071
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our NVidia patch has to be ifdef'd, looks like `task_sched.h` has only been recently introduced: https://github.com/torvalds/linux/commits/b24413180f5600bcb3bb70fbed5cf186b60864bd/include/linux/sched/task_stack.h
