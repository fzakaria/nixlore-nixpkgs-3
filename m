From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Wed, 01 Aug 2018 12:42:45 +0000
Message-ID: <44183.c409561249@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-409561249
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It seems we may well need multiple bug reports. I'm seeing something similar with a [custom 4.13 kernel](https://github.com/RadeonOpenCompute/ROCK-Kernel-Driver/tree/roc-1.8.x) from AMD. My symptoms are that when using GDM, I get a logins screen but when I log in, I get a gray screen then bounced back to the login screen. `journalctl` shows X failing to start, but nothing else I noticed. With sddm, I get a totally unresponsive black screen with an underscore in the top left; no login screen or anything. Both of these are with the mesa [reversion](https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-409456207) suggested above.~~

~~Is a bisect of nixpkgs the best way forward for me?~~
I misapplied the suggested fix. Using `mesa_drivers-18.0.5` solved the problem for me.
