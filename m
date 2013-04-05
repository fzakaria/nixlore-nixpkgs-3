From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teeworlds segfaults
Date: Fri, 05 Apr 2013 20:21:33 +0000
Message-ID: <447.c15978502@nixpkgs.nixlore.dev>
In-Reply-To: <447@nixpkgs.nixlore.dev>
References: <447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447#issuecomment-15978502
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Humm maybe it's the same segfault I see in doom3. I just tested teeworlds, and it segfaults for me _only_ if I start it full-screen in a video mode different than that used at execution time. The same happens for me with doom3.

```
Program received signal SIGSEGV, Segmentation fault.
0x00007ffff300d1a1 in brw_update_renderbuffer_surface () from /nix/store/328cx363mh8sfsxds40r7h5ilmlfigcb-mesa-8.0.4/lib/dri/i965_dri.so
```

To overcome this, I first switch to the videomode desired by the game with 'xrandr', and then launch it.
Another solution is to change the game settings (maybe editing files) so it doesn't go full screen, or the full screen video mode matches that of execution time.

Or maybe the issue isn't related at all, who knows. But for me, doom3 is caught by gdb at the same place.
