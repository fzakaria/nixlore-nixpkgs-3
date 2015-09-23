From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox VMs cause hard lockups with linux 3.18(?)
Date: Wed, 23 Sep 2015 17:03:03 +0000
Message-ID: <9912.c142664017@nixpkgs.nixlore.dev>
In-Reply-To: <9912@nixpkgs.nixlore.dev>
References: <9912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9912#issuecomment-142664017
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat According to nvidia the max xorg-server version for each driver version is
```
355.xx,   xorg <=1.17.x, kernel <=4.2
352.xx,   xorg <=1.17.x, kernel <=4.2 (stable) <- default
340.xx,   xorg <=1.17.x, kernel <=4.2
304.xx,   xorg <=1.16.x, kernel <=3.16
173.14.x, xorg <=1.15.x, kernel <=3.13
96.43.x,  xorg <=1.12.x, kernel <=3.7
71.86.x,  xorg <=?,      kernel <=?
```
Regardless of what nvidia says for kernels you could probably patch the kernel module to work with newer kernels.

I can't remember the exact details and I can't find it at the moment, but xorg made breaking api changes to do with the cursor, so everything should work in 304.xx, with 1.17, but you may or may not have a cursor.

I'll add is back to the PR for now regardless, but I'll have to dig out an old card and run some tests to see if it works with everything.
