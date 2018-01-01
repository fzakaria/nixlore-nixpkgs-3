From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11 384.98 no longer compiles with linuxPackages_latest 4.14.9 on NixOS 17.09
Date: Mon, 01 Jan 2018 19:51:23 +0000
Message-ID: <33284.c354672627@nixpkgs.nixlore.dev>
In-Reply-To: <33284@nixpkgs.nixlore.dev>
References: <33284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33284#issuecomment-354672627
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be upstream problem. Adding `#include <linux/sched/task_stack.h>` on top of ./kernel/nvidia-uvm/uvm8_va_block.c should fix the issue.
