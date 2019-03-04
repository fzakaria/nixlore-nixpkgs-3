From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] chromium: Add optional vaapi hw video decoding support
Date: Mon, 04 Mar 2019 02:00:18 +0000
Message-ID: <56794.c469092918@nixpkgs.nixlore.dev>
In-Reply-To: <56794@nixpkgs.nixlore.dev>
References: <56794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56794#issuecomment-469092918
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this is working? (Easiest way is probably to observe a YouTube 4K video which should be *very* noticeable if decoded on the CPU.)
There are a few patches missing that Arch Linux uses that are only in Chromium upstream with version 73: https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/chromium&id=53de8f9a9b72a1cf7b0438a109240104d1303eb6#n96
Since we missed the cutoff date for 19.03 (I had higher priorities unfortunately), I suggest we wait until 73 is released (estimated for the 12th) so it's cleaner.
I would also suggest following the example of all the other distros and enabling the patch by default if it works, since we really don't want people to have to build their own version of Chromium.
