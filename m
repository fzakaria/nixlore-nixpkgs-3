From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] chromium: Add optional vaapi hw video decoding support
Date: Mon, 04 Mar 2019 23:53:59 +0000
Message-ID: <56794.c469475771@nixpkgs.nixlore.dev>
In-Reply-To: <56794@nixpkgs.nixlore.dev>
References: <56794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56794#issuecomment-469475771
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new one add the missing patches from Arch relaxing libva version check while enforcing they are only applied on chromium 72.
It also actually set use_vaapi to true, an oversight in the first patch.

Sadly I must report that it still doesn't work as expected, h264 test videos are still decoded through software ffmpeg.
Can someone take a look at it ? Chromium takes ages to build on my current dev machine so someone with a better rig might have a quicker iterating cycle.
Thanks.
