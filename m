From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raddebugger: init at v0.9.30-alpha
Date: Fri, 02 Oct 2026 03:38:43 +0000
Message-ID: <555219.c5945163589@nixpkgs.nixlore.dev>
In-Reply-To: <555219@nixpkgs.nixlore.dev>
References: <555219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555219#issuecomment-5945163589
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261002033843.SDCAwYHsmFlaet3No1TP4hG3w7CpNNlcm2RE8kcltlU@z>

Oh oops, didn't see this when I made #569274 (I think I searched for `raddbg` instead of `raddebugger`). I will note that this is not generic on compiler (so if someone wants to build with gcc instead of clang, which is technically supported upstream, it will not work). There are also other smaller issues like the platform, no `libllvm` nor `zenity`, and excess/unneeded libraries (`egl-wayland` doesn't seem to do anything, as this package does not work on native wayland on my system).

I am importing improvements from this into my PR, but if you want to introduce those fixes here I can also close mine.
