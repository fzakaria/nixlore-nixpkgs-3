From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.tmpSize option to adjust tmpfs size at /tmp
Date: Sun, 26 Oct 2014 12:47:40 +0000
Message-ID: <4593.c60516258@nixpkgs.nixlore.dev>
In-Reply-To: <4593@nixpkgs.nixlore.dev>
References: <4593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4593#issuecomment-60516258
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used to do builds from RAM for some time, but switched back. When doing a large rebuild on my system (i7, 4 cores + 4 hypercores, 8Gb RAM) I always ran out of memory. Things that have large sources like libreoffice, kernel, qt, firefox, chromium and things that use lots of disk space for intermediate files during builds (haskell packages, mongodb, rethinkdb) seem to end up building concurrently after most small builds are done. When the memory limit hits, and things start swapping, the system gets nearly unusable for other things like playing music or browsing the web. 
And that's with swap on SSD, so it will be worse on normal HDD. I tried lowering the number of concurrent builds to 4 and even 2. That helped, but at the cost of longer total build times. So yes, building things from RAM does speed things up immensely for smaller builds, but fails horribly if RAM is exhausted. Enabling it by default is probably a very bad choice.
