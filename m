From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_linux-hardkernel:_4.14.47-139_->_4.14.55-146._A?= =?utf-8?q?dditionally,_use_vendo=E2=80=A6?=
Date: Thu, 19 Jul 2018 20:16:07 +0000
Message-ID: <43637.c406400602@nixpkgs.nixlore.dev>
In-Reply-To: <43637@nixpkgs.nixlore.dev>
References: <43637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43637#issuecomment-406400602
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so, I did some digging and I think I figured out the issue.

- The error is happening [here](https://github.com/hardkernel/linux/blob/odroidxu4-4.14.y/drivers/gator/gator_events_mali_midgard.c#L25) because the header file isn't found
- That file is included in the [Makefile here](https://github.com/hardkernel/linux/blob/odroidxu4-4.14.y/drivers/gator/Makefile#L54-L58) if the `CONFIG_GATOR_MALI_MIDGARD` flag is set to `y`.
- The `odroidxu4_defconfig` file sets it to `y` [here](https://github.com/hardkernel/linux/blob/odroidxu4-4.14.y/arch/arm/configs/odroidxu4_defconfig#L5458).

So, you should be able to set `GATOR_MALI_MIDGARD n` to solve the problem, I think? There's some question of what happens with [this block of the Makefile](https://github.com/hardkernel/linux/blob/odroidxu4-4.14.y/drivers/gator/Makefile#L21-L51), but I'd try out the `GATOR_MALI_MIDGARD n` first.
