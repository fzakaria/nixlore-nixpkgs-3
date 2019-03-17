From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Sun, 17 Mar 2019 14:39:51 +0000
Message-ID: <57770.c473671837@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-473671837
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I have listed `linuxPackages_latest` (5.0.2 according to uname) as my `boot.kernelPackages`, and the result is interesting, to say the least. The table in the first post still applies to a T, but vkcube no longer works as intended. The cube renders as usual, but it doesn't spin, and can't be closed via i3's window close (it's as if it was capturing window input). They can be closed via xkill (which causes a SIGSEGV), kill (SIGTERM), and Ctrl  + C in the terminal it was executed, so it is not that the program has actually crashed.

All of this makes me think none of the programs are actually unable to render at all, but that they get stuck on the first one or two frames, which for many games happens to be a black frame. It's as if the "stream" became non-writable after the first frame.

Is anyone else experiencing the same issue?
