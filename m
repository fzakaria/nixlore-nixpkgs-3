From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Wed, 20 Jan 2016 20:21:32 +0000
Message-ID: <11817.c173348436@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-173348436
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed what was causing an issue with the patches being merged in my new proposal.
It just lacks a patch which can be used to enable lock debugging if fglrx is loaded (it should not have been a default.)

Having looked at the driver in much more detail now, I can say that now that it runs that's great but I am not overly pleased with the expression itself going forward.
Useful binaries such as clintfo are not being copied and atieventsd is not present at all (this means no laptop lid close support yet. try man atieventsd)
Also, the entire output folder is being copied into the run directory and I think we only need the kernel module now that we take priority over mesa if ati_unfree is selected.

So I will be looking to clean all that up in the future when I get some free time (new job lol.)
