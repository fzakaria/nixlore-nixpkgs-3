From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x11vnc: 0.9.13 -> 0.9.15, adding maintainer
Date: Wed, 17 Oct 2018 18:15:32 +0000
Message-ID: <48613.c430733419@nixpkgs.nixlore.dev>
In-Reply-To: <48613@nixpkgs.nixlore.dev>
References: <48613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48613#issuecomment-430733419
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When invoked with the `-xdummy` switch, x11vnc calls the supplied `Xdummy` script, which will compile the C code at the end of that same script file into a library.
It appears `x11vnc` will then use this library to intercept system calls via LD_PRELOAD to make _stuff_ work better with the dummy device driver.
[Here's the help text from the script, which explains the gist of it much better.](https://github.com/LibVNC/x11vnc/blob/0c2dc5e4305dcb6228b8bb14f726ac9c77b530b4/misc/Xdummy.in#L54)

For this, it needs a working C compiling environment during runtime, with `gcc` and all. I have yet to figure out how to get that working. Any tips?
