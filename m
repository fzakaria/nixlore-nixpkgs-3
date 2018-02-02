From: "mbacilieri" <mbacilieri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Fri, 02 Feb 2018 21:20:25 +0000
Message-ID: <24711.c362710956@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-362710956
X-GitHub-Login: mbacilieri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my experience, there is no way to use any kernel >=4 with a nvidia discrete card such as in a laptop.
From last summer (I mean July 2017) I was in trouble every kernel update. Every new kernel something was not working. Today, I'm still stuck to 3.19: kernel 4.4 is unusable for _DSM not found, 4.8 has a strange huge slow tearing in every window render to be unusable. Neither 4.4 than 4.8 recognize the wireless card. The kernel 4.13 hwe works but has doesn't shut down propery, neither suspend works; touchpad is not recognized. Through the various release of the kernel I experienced a mix of these issues. The only constant is the kernel is unusable.
I tryed almost every boot parameters I found everywere which worked for someone, like i8042.nopnp, i915.enable_fbc, _psr, _rc6, blacklist nvidiafb and so on. No way.
If you are in my situation, I think the only thing you can do is to find a kernel 3.19 and use that.
