From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor to generic
Date: Sun, 01 Mar 2015 06:07:58 +0000
Message-ID: <6602.c76578372@nixpkgs.nixlore.dev>
In-Reply-To: <6602@nixpkgs.nixlore.dev>
References: <6602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6602#issuecomment-76578372
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu
No, I used `ffmpeg_0_10` instead since it is branch 0.10.x and not version 10.  I changed it so that branches uses the following format `ffmpeg_<version>_<branch>`.

I only replaced 0.6 with 0.5 on builds that are already broken and I can't test further to see if they compile against newer versions.  0.6 contains build errors with vappi & ffserver and 0.5 on the other hand has had a lot of support and fixes back ported because a few of the major distros (debian & ubuntu in lts releases) continued to use it up until a couple of years ago.  0.6 would be OK if you are only linking against libav, but if anyone actually uses it, it is missing ffserver (despite the fact that it may not be of use to most people).
