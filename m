From: "gromif" <gromif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/amdgpu: overdrive default ppfeaturemask disables GFXOFF and breaks s2idle on Navi 48
Date: Fri, 18 Dec 2026 10:36:11 +0000
Message-ID: <564601.c7837853299@nixpkgs.nixlore.dev>
In-Reply-To: <564601@nixpkgs.nixlore.dev>
References: <564601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564601#issuecomment-7837853299
X-GitHub-Login: gromif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same experience with my ASUS TUF RX 9070 XT. With the default `amdgpu.ppfeaturemask=0xfffd7fff`, the GPU never reached its proper idle power state: idle consumption stayed around 25-35W and GPU voltage remained around 0.6V. Not sure about 250 W from the wall.

Changing the mask to `0xfff7ffff` fixed the issue. Idle power dropped to 7W, and voltage now drops to around 0.1V (LACT). Overdrive still works, and the GPU clocks down correctly.

Please consider changing the default to avoid this unnecessary idle power consumption, or at least consider adding a short note for users about the issue.
